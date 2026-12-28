; Polished Online
if DEF(PO_CUSTOM_PORT)
DEF PO_PORT EQU PO_CUSTOM_PORT
assert 1 <= PO_PORT && PO_PORT <= 65535
else
DEF PO_PORT EQU 57409
endc

DEF PO_CMD_DISCONNECT   EQU $00
DEF PO_CMD_STATUS       EQU $01
; $02 is reserved. Online Wonder Trade uses the authenticated Trade Corner.
DEF PO_CMD_SETINFO      EQU $03
DEF PO_CMD_GETINFO      EQU $04
DEF PO_CMD_LISTUSERS    EQU $05
DEF PO_CMD_BATTLEUSER   EQU $06
DEF PO_CMD_TRADEUSER    EQU $07
DEF PO_CMD_GETBATTLE    EQU $08
DEF PO_CMD_BATTLETURN   EQU $09
DEF PO_CMD_TRADETURN    EQU $0a
DEF PO_CMD_SETREPLY     EQU $0b
DEF PO_CMD_GETINFO_VER  EQU $0c
DEF PO_CMD_MENU         EQU $0d
DEF PO_CMD_JOIN         EQU $0e
DEF PO_CMD_FINDPARTNER  EQU $0f
DEF PO_CMD_CORNER       EQU $10
DEF PO_CMD_SECURE       EQU $11
DEF PO_CMD_LISTFIRST    EQU $12
DEF PO_CMD_LISTPAGE     EQU $13

; Menu order also determines the destination sent with JOIN.
DEF PO_MODE_MENU        EQU 0
DEF PO_MODE_PUBLIC      EQU 1
DEF PO_MODE_LINK        EQU 2 ; JOIN sends the activity instead
DEF PO_MODE_ROOM        EQU 3
DEF PO_MODE_LEGACY      EQU 4 ; public roster on servers without MENU

DEF PO_SIGNAL_ERROR       EQU $81
DEF PO_SIGNAL_ASKBATTLE   EQU $86
DEF PO_SIGNAL_ASKTRADE    EQU $87

DEF PO_STATUS_CLOSED      EQU $00

DEF PO_REPLY_ACCEPT       EQU $00
DEF PO_REPLY_REJECT       EQU $01
DEF PO_REPLY_WAIT         EQU $02

DEF PO_ERROR_OK           EQU $00 ; no error, but some functions return this
DEF PO_ERROR_UNKNCMD      EQU $01
DEF PO_ERROR_UNKNUSER     EQU $02
DEF PO_ERROR_BADINFO      EQU $03
DEF PO_ERROR_INCOMPATIBLE EQU $04
DEF PO_ERROR_UNAUTHORIZED EQU $05
DEF PO_ERROR_WITHANOTHER  EQU $06
DEF PO_ERROR_REJECTED     EQU $07
DEF PO_ERROR_DESYNCED     EQU $08
DEF PO_ERROR_TIMEOUT      EQU $09
; Local notices. These values do not appear on the wire.
DEF PO_ERROR_WITHDRAWN    EQU $0a
DEF PO_ERROR_TRADE_ENDED  EQU $0b
DEF PO_ERROR_BATTLE_ENDED EQU $0c
DEF PO_ERROR_NO_LEAD      EQU $0d
DEF PO_ERROR_BAD_RECORD   EQU $0e
DEF PO_ERROR_OFFLINE      EQU $ff

if DEF(PO_LOCAL)
PolishedOnline_LocalIP:
	db 127, 0, 0, 1
elif DEF(PO_CUSTOM_IP)
MACRO po_server_ip
	assert _NARG == 4, "Supply all four IPv4 octets"
	rept _NARG
		assert 0 <= \1 && \1 <= 255, "An IPv4 octet must be between 0 and 255"
		db \1
		shift
	endr
ENDM
PolishedOnline_ServerIP:
	; Expand the comma-separated value before RGBASM counts macro arguments.
	DEF po_emit_server_ip EQUS "po_server_ip {PO_CUSTOM_IP}"
	po_emit_server_ip
PURGE po_emit_server_ip, po_server_ip
elif DEF(PO_CUSTOM_HOST)
PolishedOnline_ServerHost:
	asciistr PO_CUSTOM_HOST
assert @ - PolishedOnline_ServerHost <= MOBILE_MAX_PACKET_SIZE
else
PolishedOnline_Addr:
	asciistr "fiq.se"

PolishedOnline_BackupIP:
	db 71, 19, 149, 30
endc

PO_Connect::
; Connects to Polished Online. Returns z if we're unable to connect.
if DEF(PO_LOCAL)
	ld hl, PolishedOnline_LocalIP
elif DEF(PO_CUSTOM_IP)
	ld hl, PolishedOnline_ServerIP
elif DEF(PO_CUSTOM_HOST)
	ld hl, PolishedOnline_ServerHost
else
	ld hl, PolishedOnline_Addr
	ld bc, PO_PORT
	call ConnectToDomain
	jr nz, .success

	; DNS query probably failed. Try connecting by IP.
	ld hl, PolishedOnline_BackupIP
endc
	ld bc, PO_PORT
if DEF(PO_CUSTOM_HOST)
	call ConnectToDomain
else
	call ConnectToIP
endc
	ret z

.success
	ld hl, wOptions1
	ld a, [hl]
	push af
	set NO_TEXT_SCROLL, [hl]
	xor a
	ld hl, wPO_Lobby
	ld bc, wPO_LobbyEnd - wPO_Lobby
	rst ByteFill
	call PO_Lobby
	; Uploading recalculates party stats. Leave the desk with the last
	; saved party, including any trades that completed successfully.
	farcall LoadPokemonData
	call CloseSubmenu
	pop af
	ld [wOptions1], a
	or 1
	ret

PO_Lobby:
	call FadeToMenu
	call PO_InitLobby
	ld a, [wPO_LinkError]
	and a
	jr z, .register
	cp PO_ERROR_OFFLINE
	jmp z, .offline
	cp PO_ERROR_REJECTED
	jr nz, .show_error
	ld a, [wPO_Activity]
	cp PO_CMD_TRADEUSER
	ld a, PO_ERROR_TRADE_ENDED
	jr z, .show_error
	ld a, PO_ERROR_BATTLE_ENDED
.show_error
	call PO_ShowError
.register
	xor a
	ld [wPO_LinkError], a
	call PO_ShowJoining
	call PO_GetStatus
	jr c, .offline
	jr z, .closed
	ld a, [wMobileService]
	and a
	jr nz, .teala
	; Select the lobby before advertising a complete profile. Players
	; entering codes must never briefly appear in the public roster.
	ld a, [wPO_Mode]
	and a
	jr nz, .upload
	call PO_ProbeMenu
	jr c, .registration_error
	jr nz, .disconnect
	; Only legacy servers need the profile before opening the roster.
	ld a, [wPO_Mode]
	and a
	jr z, .roster
.upload
	call PO_UploadProfile
	jr c, .registration_error
	ld a, [wPO_BattleResult]
	and a
	call nz, PO_ShowBattleOutcome

.roster
	call PO_FindPartner
	jr c, .offline
	jr z, .disconnect
	ld a, [wPO_Content]
	ld [wPO_HostID], a
	call PO_ShowLoading
	call PO_DownloadProfile
	jr c, .load_error
	ld a, [wPO_Activity]
	cp PO_CMD_BATTLEUSER
	call z, PO_ShowMatchup
	call PO_PlayLink
	jr PO_Lobby

.load_error
	ld a, b
	and a
	jr z, .offline
	ld a, [wPO_Content]
	push af
	ld b, PO_REPLY_REJECT
	call PO_SetReply
	pop af
	call PO_ShowError
	jr .roster

.registration_error
	ld a, b
	and a
	jr z, .offline
	ld a, [wPO_Content]
	call PO_ShowError
	jr .disconnect
.teala
	call TC_Visit
	jr c, .offline
	jr .disconnect
.closed
	call PO_ShowClosed
.disconnect
	jmp PO_Disconnect
.offline
	jmp PO_ShowOffline

PO_PlayLink:
	; Switch to the game link only after the entire profile arrived.
	; The battle engine still uses the serial clock to identify the host.
	ld a, [wPO_UserID]
	ld hl, wPO_HostID
	cp [hl]
	ld a, USING_INTERNAL_CLOCK
	jr nz, .client
	ld a, USING_EXTERNAL_CLOCK
.client
	ldh [hSerialConnectionStatus], a
	call ExitMenu
	ld a, [wPO_Activity]
	cp PO_CMD_TRADEUSER
	jr nz, .battle
	ld a, LINK_MOBILE_TRADE
	ld [wLinkMode], a
	farcall InitTradeMenuDisplay
	jr .return

.battle
	call ClearScreen
	call PO_StartBattle
.return
	xor a
	ldh [hBGMapMode], a
	ld [wLinkMode], a
	ld [wMonType], a
	ld a, CONNECTION_NOT_ESTABLISHED
	ldh [hSerialConnectionStatus], a
	farcall LoadPokemonData
	jmp LoadMapPart

PO_StartBattle:
	ld a, LINK_MOBILE_BATTLE
	ld [wLinkMode], a
	ld a, PO_RNG_LENGTH ; request an initial stream for entry abilities and speed ties
	ld [wPO_RNGPointer], a
	ld a, [wOTPlayerGender]
	assert PLAYER_MALE + 1 == CAL
	assert PLAYER_FEMALE + 1 == CARRIE
	assert PLAYER_ENBY + 1 == JACKY
	assert PLAYER_BETA + 1 == EUNA
	inc a
	ld [wOtherTrainerClass], a
	xor a ; TRAINERPAL_NONE
	ld [wTrainerPal], a

	ld hl, wOptions2
	ld a, [hl]
	push af
	and ~(BATTLE_SWITCH | BATTLE_PREDICT)
	ld [hl], a
	ld hl, wOTPlayerName
	ld de, wOTClassName
	ld bc, NAME_LENGTH
	rst CopyBytes
	call ReturnToMapFromSubmenu
	ldh a, [rIE]
	push af
	ldh a, [rIF]
	push af
	xor a
	ldh [rIF], a
	ldh a, [rIE]
	set B_IE_STAT, a
	ldh [rIE], a
	pop af
	ldh [rIF], a
	farcall StartBattle
	ldh a, [rIF]
	ld h, a
	xor a
	ldh [rIF], a
	pop af
	ldh [rIE], a
	ld a, h
	ldh [rIF], a
	pop af
	ld [wOptions2], a
	ret

INCLUDE "engine/mobile/protocol.asm"
INCLUDE "engine/mobile/lobby.asm"
INCLUDE "engine/mobile/codes.asm"
INCLUDE "engine/mobile/lobby_ui.asm"
INCLUDE "engine/mobile/keypad.asm"
INCLUDE "engine/mobile/secure.asm"
INCLUDE "engine/mobile/corner.asm"
INCLUDE "engine/mobile/corner_ui.asm"
INCLUDE "engine/mobile/listings.asm"
INCLUDE "engine/mobile/havewant.asm"
INCLUDE "engine/mobile/matchup.asm"
INCLUDE "engine/mobile/trade_link.asm"
