; AES-128 encryption only, FIPS 197. The state and round keys use column
; order. No decryption primitive is needed for CMAC or counter mode.
; Keep the lookup table in a single page for the SM83's byte registers.
PUSHS
SECTION "Trade Corner AES-SIV", ROMX, ALIGN[8]
AESSBox:
	db $63,$7c,$77,$7b,$f2,$6b,$6f,$c5,$30,$01,$67,$2b,$fe,$d7,$ab,$76
	db $ca,$82,$c9,$7d,$fa,$59,$47,$f0,$ad,$d4,$a2,$af,$9c,$a4,$72,$c0
	db $b7,$fd,$93,$26,$36,$3f,$f7,$cc,$34,$a5,$e5,$f1,$71,$d8,$31,$15
	db $04,$c7,$23,$c3,$18,$96,$05,$9a,$07,$12,$80,$e2,$eb,$27,$b2,$75
	db $09,$83,$2c,$1a,$1b,$6e,$5a,$a0,$52,$3b,$d6,$b3,$29,$e3,$2f,$84
	db $53,$d1,$00,$ed,$20,$fc,$b1,$5b,$6a,$cb,$be,$39,$4a,$4c,$58,$cf
	db $d0,$ef,$aa,$fb,$43,$4d,$33,$85,$45,$f9,$02,$7f,$50,$3c,$9f,$a8
	db $51,$a3,$40,$8f,$92,$9d,$38,$f5,$bc,$b6,$da,$21,$10,$ff,$f3,$d2
	db $cd,$0c,$13,$ec,$5f,$97,$44,$17,$c4,$a7,$7e,$3d,$64,$5d,$19,$73
	db $60,$81,$4f,$dc,$22,$2a,$90,$88,$46,$ee,$b8,$14,$de,$5e,$0b,$db
	db $e0,$32,$3a,$0a,$49,$06,$24,$5c,$c2,$d3,$ac,$62,$91,$95,$e4,$79
	db $e7,$c8,$37,$6d,$8d,$d5,$4e,$a9,$6c,$56,$f4,$ea,$65,$7a,$ae,$08
	db $ba,$78,$25,$2e,$1c,$a6,$b4,$c6,$e8,$dd,$74,$1f,$4b,$bd,$8b,$8a
	db $70,$3e,$b5,$66,$48,$03,$f6,$0e,$61,$35,$57,$b9,$86,$c1,$1d,$9e
	db $e1,$f8,$98,$11,$69,$d9,$8e,$94,$9b,$1e,$87,$e9,$ce,$55,$28,$df
	db $8c,$a1,$89,$0d,$bf,$e6,$42,$68,$41,$99,$2d,$0f,$b0,$54,$bb,$16
assert @ - AESSBox == 256

AESExpand:
; Expand the 16 bytes at hl into 11 round keys.
	ld de, wAESKeys
	ld bc, 16
	rst CopyBytes
	ld hl, wAESKeys
	ld a, 1
.next
	ld [wAESRcon], a
	push hl
	ld bc, 12
	add hl, bc
	ld b, HIGH(AESSBox)
for i, 4
	ld a, [hli]
	ld c, a
	ld a, [bc]
	ld [wAESRotWord + (i + 3) % 4], a
endr
	pop hl
	ld a, [wAESRcon]
	ld c, a
for i, 4
	ld a, [wAESRotWord + i]
if i == 0
	xor c
endc
	xor [hl]
	inc hl
	ld [de], a
	inc de
endr
	; bc follows de at a distance of one word.
	push hl
	ld hl, -4
	add hl, de
	ld b, h
	ld c, l
	pop hl
rept 12
	ld a, [bc]
	inc bc
	xor [hl]
	inc hl
	ld [de], a
	inc de
endr
	ld a, [wAESRcon]
	cp $36
	ret z
	add a
	jmp nc, .next
	xor $1b
	jmp .next

AESEncrypt:
; Encrypt wAESState in place with the current round keys.
	ld de, wAESKeys
	call .add_key
	ld a, 10
.round
	push af
	push de
	; SubBytes and ShiftRows. For column-major state, the source for
	; destination i is (column + row) * 4 + row, modulo 16.
	ld hl, wAESShift
	ld b, HIGH(AESSBox)
for i, 16
	ld a, [wAESState + (i * 5) % 16]
	ld c, a
	ld a, [bc]
	ld [hli], a
endr
	pop de
	pop af
	push af
	push de
	dec a
	jr z, .last
	call .mix
	jr .add
.last
	ld hl, wAESShift
	ld de, wAESState
	ld bc, 16
	rst CopyBytes
.add
	pop de
	call .add_key
	pop af
	dec a
	jmp nz, .round
	ret

.add_key
	ld hl, wAESState
rept 16
	ld a, [de]
	inc de
	xor [hl]
	ld [hli], a
endr
	ret

.mix
	ld hl, wAESShift
	ld de, wAESState
.column
	ld a, [hli]
	ld [wAESRotWord], a
	xor [hl]
	inc hl
	xor [hl]
	inc hl
	xor [hl]
	ld c, a
	dec hl
	dec hl
	dec hl
	; Each output is x[i] ^ column sum ^ xtime(x[i] ^ x[i+1]).
for i, 4
if i < 3
	ld a, [hli]
	xor [hl]
	dec hl
else
	ld a, [wAESRotWord]
	xor [hl]
endc
	add a
	ld b, a
	sbc a
	and $1b
	xor b
	xor c
	xor [hl]
	inc hl
	ld [de], a
	inc de
endr
	ld a, l
	cp LOW(wAESShift + 16)
	jr nz, .column
	ret
; SIV code follows in this same ROM bank.
