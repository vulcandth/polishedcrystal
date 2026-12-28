; Direct Trade Corner frames over the adapter's ordinary TCP connection.
; The header carries a fresh server challenge, persistent visit counter,
; request number, direction/operation, and exact number of payload bytes.
; Nothing from a response may reach the party or save before TC_Open.
DEF TC_PAIR     EQU 1
DEF TC_SIGNIN   EQU 2
DEF TC_RECEIPT  EQU 3
DEF TC_DEPOSIT  EQU 4
DEF TC_SEARCH_GTS EQU 5
DEF TC_COLLECT  EQU 6
DEF TC_BROWSE_GTS EQU 7
DEF TC_PREFIX   EQU 1 + 8 + 1
DEF TC_HEADER   EQU 24
DEF TC_MAX_BODY EQU 88

TC_Exchange:
; a = verb, b = bytes in wTC_Body, c = successful response bytes after status
	ld [wTC_Verb], a
	ld a, b
	ld [wTC_Length], a
	ld a, c
	inc a
	ld [wTC_Expected], a
	farcall TC_Seal
	ld a, [wTC_SealedLength]
	add TC_PREFIX
	ld b, a
	ld a, PO_CMD_SECURE
	call PO_ExchangeData
	ret c
	ld a, [wPO_ResponseSize]
	sub TC_PREFIX
	jr c, .invalid
	ld hl, wTC_SealedLength
	cp [hl]
	jr nz, .invalid
	cp 48
	jr c, .invalid
	cp 129
	jr nc, .invalid
	and $f
	jr nz, .invalid
	ld hl, wTC_PublicID
	ld de, wTC_Handle
	ld c, 8
	call StringCmp
	jr nz, .invalid
	farcall TC_Open
	jr nz, .invalid
	ld hl, wTC_Index + 1
	inc [hl]
	jr nz, .ok
	dec hl
	inc [hl]
	jr z, .invalid
.ok
	ld a, [wTC_Body]
	and a
	jmp nz, PO_ProfileError
	ret
.invalid
TC_BadReply:
	; Corrupted replies must not prompt a player to replace the pairing.
	ld a, PO_ERROR_BAD_RECORD
	jmp PO_ProfileError

INCLUDE "engine/mobile/aes.asm"

; NIST SP 800-108 counter-mode KDF with CMAC, L = 384 bits.
; hl = 128-bit website pairing key or saved device key.
TC_Derive:
	call AESExpand
	; CMAC K1 = double(AES(0)) for complete blocks (RFC 4493).
	call .subkey
	ld hl, .Input
	ld de, wAESInput
	ld bc, 16
	rst CopyBytes
	ld de, wTC_Derived
	ld a, 1
.block
	push af
	push de
	ld [wAESInput + 3], a
	ld hl, wAESInput
	ld de, wAESState
	ld bc, 16
	rst CopyBytes
	ld hl, wAESSubkey
	call TC_XorState
	call AESEncrypt
	pop de
	ld hl, wAESState
	ld bc, 16
	rst CopyBytes
	pop af
	inc a
	cp 4
	jr nz, .block
	; For one complete, block-aligned input and no associated data,
	; S2V XORs CMAC(0^128) into the last plaintext block before CMAC.
	; Fold this together with K1 for every record in this visit.
	ld hl, wTC_MacKey
	call AESExpand
	call .subkey
	ld hl, wAESSubkey
	ld de, wAESState
	ld bc, 16
	rst CopyBytes
	call AESEncrypt
	ld hl, wAESSubkey
	call TC_XorState
	ld hl, wAESState
	ld de, wTC_Mask
	ld bc, 16
	rst CopyBytes
	ret
.Input:
	db 0, 0, 0, 0, $50, $4f, $2d, $54, $43, $2d, $31, 0, 0, 0, 1, $80
.subkey
	call TC_ZeroState
	call AESEncrypt
	ld hl, wAESState + 15
	ld de, wAESSubkey + 15
	ld b, 16
	and a
.double
	ld a, [hld]
	rla
	ld [de], a
	dec de
	dec b
	jr nz, .double
	sbc a
	and $87
	ld hl, wAESSubkey + 15
	xor [hl]
	ld [hl], a
	ret

TC_ZeroState:
	xor a
	ld hl, wAESState
	ld bc, 16
	rst ByteFill
	ret

TC_XorState:
	ld de, wAESState
	ld b, 16
.loop
	ld a, [de]
	xor [hl]
	ld [de], a
	inc de
	inc hl
	dec b
	jr nz, .loop
	ret

TC_Seal:
	ld hl, wTC_PublicID
	ld de, wTC_Handle
	ld bc, 8
	rst CopyBytes
	ld hl, wTC_Context
	ld de, wTC_Header
	ld bc, TC_HEADER
	rst CopyBytes
	ld a, [wTC_Length]
	ld c, a
	ld b, 0
	ld hl, wTC_Body
	add hl, bc
	add TC_HEADER + 15
	and $f0
	add 16
	ld [wTC_SealedLength], a
	sub TC_HEADER + 16
	sub c
	jr z, .sealed
	ld c, a
	xor a
	rst ByteFill
.sealed
	call TC_ComputeSIV
	ld hl, wAESState
	ld de, wTC_SIV
	ld bc, 16
	rst CopyBytes
	jmp TC_CounterMode

TC_Open:
	call TC_CounterMode
	call TC_ComputeSIV
	; Compare the whole tag before inspecting a single plaintext byte.
	ld hl, wAESState
	ld de, wTC_SIV
	ld bc, 16
.compare
	ld a, [de]
	xor [hl]
	or b
	ld b, a
	inc hl
	inc de
	dec c
	jr nz, .compare
	and a
	ret nz
	ld hl, wTC_Context
	ld de, wTC_Header
	ld c, TC_HEADER - 2
	call StringCmp
	ret nz
	ld a, [de]
	xor $80
	cp [hl]
	ret nz
	inc de
	ld a, [wTC_Body]
	and a
	ld a, 1
	jr nz, .length
	ld a, [wTC_Expected]
.length
	ld b, a
	ld a, [de]
	cp b
	ret nz
	add TC_HEADER + 15
	and $f0
	add 16
	ld hl, wTC_SealedLength
	cp [hl]
	ret nz
	ld c, b
	ld b, 0
	ld hl, wTC_Body
	add hl, bc
	sub TC_HEADER + 16
	sub c
	ret z
	ld c, a
.padding
	ld a, [hli]
	and a
	ret nz
	dec c
	jr nz, .padding
	ret

; RFC 5297, one S2V input of 2 to 7 full blocks.
TC_ComputeSIV:
	ld hl, wTC_MacKey
	call AESExpand
	call TC_ZeroState
	ld hl, wTC_Plain
	ld a, [wTC_SealedLength]
	sub 16
.block
	sub 16
	push af
	call TC_XorState
	pop af
	jr z, .last
	push af
	push hl
	call AESEncrypt
	pop hl
	pop af
	jr .block
.last
	ld hl, wTC_Mask
	call TC_XorState
	jmp AESEncrypt

TC_CounterMode:
	ld hl, wTC_CtrKey
	call AESExpand
	ld hl, wTC_SIV
	ld de, wAESCounter
	ld bc, 16
	rst CopyBytes
	ld hl, wAESCounter + 8
	res 7, [hl]
	ld hl, wAESCounter + 12
	res 7, [hl]
	ld hl, wTC_Plain
	ld a, [wTC_SealedLength]
	sub 16
.block
	push af
	push hl
	ld hl, wAESCounter
	ld de, wAESState
	ld bc, 16
	rst CopyBytes
	call AESEncrypt
	pop hl
	ld de, wAESState
	ld b, 16
.byte
	ld a, [de]
	xor [hl]
	ld [hli], a
	inc de
	dec b
	jr nz, .byte
	; Clearing bit 31 above prevents carry beyond the final four bytes.
	push hl
	ld hl, wAESCounter + 15
.next
	inc [hl]
	dec hl
	jr z, .next
	pop hl
	pop af
	sub 16
	jr nz, .block
	ret

POPS
