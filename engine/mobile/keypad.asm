; Shared destination menu and eight-digit keypad for both kinds of codes.
PO_DrawMenu:
	call PO_DrawFrame
	hlcoord 1, 2
	lb bc, 8, 16
	call PO_MenuBox
	hlcoord 2, 3, wAttrmap
	call PO_LabelRow
	hlcoord 3, 3
	ld de, wPlayerName
	call PO_PlaceName
	hlcoord 11, 3
	ld de, wPlayerID
	call PO_PlaceID
	hlcoord 3, 4
	ld de, .Options
	rst PlaceString
	ld a, [wTC_Enabled]
	and a
	ld de, .Leave
	jr z, .last
	ld de, .Corner
.last
	hlcoord 3, 10
	rst PlaceString
	hlcoord 2, 4
	ld bc, 2 * SCREEN_WIDTH
	ld a, [wPO_MenuCursor]
	rst AddNTimes
	ld [hl], '▶'
	ld a, [wTC_Enabled]
	and a
	ld hl, .Descriptions
	jr z, .describe
	ld hl, .Online
.describe
	ld a, [wPO_MenuCursor]
	call GetNthString
	ld d, h
	ld e, l
	jmp PO_Message
.Options:
	db "Browse Trainers<NEXT>Link Code<NEXT>Private Room@"
.Leave:
	db "Leave@"
.Corner:
	db "Trade Corner@"
.Online:
	db "Invite a Trainer.<NEXT>A:Choose   B:Leave@"
	db "Use a shared code.<NEXT>A:Choose   B:Leave@"
	db "Meet your friends.<NEXT>A:Choose   B:Leave@"
	db "Wonder Trade, GTS<NEXT>A:Choose   B:Leave@"
.Descriptions:
	db "See who's online.<NEXT>Invite a Trainer.@"
	db "Use a shared code<NEXT>to find a partner.@"
	db "Meet your friends<NEXT>in a private room.@"
	db "Leave the lobby<NEXT>and go offline.@"

PO_DrawRosterFrame:
	ld a, [wPO_Mode]
	cp PO_MODE_ROOM
	jmp nz, PO_DrawFrame
	ld de, .Room
	call PO_DrawTitledFrame
	hlcoord 9, 1
	jmp PO_PlaceCode
.Room:
	db "Room@"

PO_DrawCodeFrame:
	ld a, [wPO_Mode]
	cp PO_MODE_ROOM
	ld de, .Room
	jr z, .title
	ld a, [wPO_Activity]
	cp PO_CMD_TRADEUSER
	ld de, .Trade
	jr z, .title
	ld de, .Battle
.title
	jmp PO_DrawTitledFrame
.Room:
	db "Private Room@"
.Trade:
	db "Link Trade@"
.Battle:
	db "Link Battle@"

PO_DrawSearch:
	call PO_DrawCodeFrame
	hlcoord 1, 2
	lb bc, 3, 16
	call PO_MenuBox
	hlcoord 2, 3, wAttrmap
	call PO_LabelRow
	hlcoord 5, 3
	ld de, .Title
	rst PlaceString
	hlcoord 5, 5
	call PO_PlaceCode
	ld de, .Searching
	jmp PO_DrawTimer
.Title:
	db "Link Code@"
.Searching:
	db "Searching for a<NEXT>partner…  B:Cancel@"

PO_ShowNoMatch:
	ld de, .Text
	jmp PO_Notice
.Text:
	db "No partner found.<NEXT>Check your code.@"

PO_PlaceCode:
; hl = start of two groups of four. Never print stale or unentered digits.
	assert PO_CODE_LENGTH == 8
	ld de, wPO_Code
	ld a, [wPO_CodeLength]
	ld c, a
	ld b, 0
.loop
	ld a, b
	cp 4
	jr nz, .digit
	inc hl
.digit
	cp c
	ld a, '-'
	jr nc, .place
	ld a, [de]
	add '0'
.place
	ld [hli], a
	inc de
	inc b
	ld a, b
	cp PO_CODE_LENGTH
	jr nz, .loop
	ret

DEF PO_KEY_DEL EQU 9
DEF PO_KEY_ZERO EQU 10
DEF PO_KEY_OK EQU 11

PO_EnterCode:
; Return nz when the player submits eight digits, z to go back.
	call PO_ResetInput
	xor a
	ld [wPO_CodeLength], a
	ld [wPO_Key], a
.draw
	call PO_DrawKeypad
.input
	call PO_LobbyInput
	bit B_PAD_B, a
	jr nz, .delete
	bit B_PAD_START, a
	jr nz, .submit
	bit B_PAD_A, a
	jr nz, .pick
	and PAD_CTRL_PAD
	jr z, .input
	call PO_MoveKey
	jr .draw
.pick
	ld a, [wPO_Key]
	cp PO_KEY_DEL
	jr z, .erase
	cp PO_KEY_OK
	jr z, .submit
	cp PO_KEY_ZERO
	jr z, .zero
	inc a
	jr .append
.zero
	xor a
.append
	ld b, a
	ld a, [wPO_CodeLength]
	cp PO_CODE_LENGTH
	jr nc, .input
	ld e, a
	ld d, 0
	ld hl, wPO_Code
	add hl, de
	ld [hl], b
	inc a
	ld [wPO_CodeLength], a
	cp PO_CODE_LENGTH
	jr nz, .draw
	; Put the cursor on OK, but require a fresh press to submit.
	ld a, PO_KEY_OK
	ld [wPO_Key], a
	jr .draw
.erase
	ld a, [wPO_CodeLength]
	and a
	jr z, .input
.delete
	ld hl, wPO_CodeLength
	ld a, [hl]
	and a
	ret z
	dec [hl]
	ld e, [hl]
	ld d, 0
	ld hl, wPO_Code
	add hl, de
	ld [hl], 0
	jr .draw
.submit
	ld a, [wPO_CodeLength]
	cp PO_CODE_LENGTH
	jr nz, .incomplete
	or 1
	ret
.incomplete
	call SpeechTextbox
	ld de, .EightDigits
	call PO_Message
	jr .input
.EightDigits:
	db "Please enter all<NEXT>eight digits.@"

PO_MoveKey:
	; Each row and column wraps independently, including Del, 0 and OK.
	ld hl, .Up
	bit B_PAD_UP, a
	jr nz, .move
	ld hl, .Down
	bit B_PAD_DOWN, a
	jr nz, .move
	ld hl, .Left
	bit B_PAD_LEFT, a
	jr nz, .move
	ld hl, .Right
.move
	ld a, [wPO_Key]
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hl]
	ld [wPO_Key], a
	ret
.Up:
	db 9, 10, 11, 0, 1, 2, 3, 4, 5, 6, 7, 8
.Down:
	db 3, 4, 5, 6, 7, 8, 9, 10, 11, 0, 1, 2
.Left:
	db 2, 0, 1, 5, 3, 4, 8, 6, 7, 11, 9, 10
.Right:
	db 1, 2, 0, 4, 5, 3, 7, 8, 6, 10, 11, 9

PO_DrawKeypad:
	call PO_DrawCodeFrame
	hlcoord 1, 2
	lb bc, 8, 16
	call PO_MenuBox
	hlcoord 2, 3, wAttrmap
	call PO_LabelRow
	hlcoord 5, 3
	call PO_PlaceCode
	hlcoord 4, 4
	ld de, .Keys
	rst PlaceString
	ld a, [wPO_Key]
	hlcoord 3, 4
	ld bc, 2 * SCREEN_WIDTH
.row
	cp 3
	jr c, .column
	sub 3
	add hl, bc
	jr .row
.column
	ld bc, 5
	rst AddNTimes
	ld [hl], '▶'
	; Give the current key a blue background (inverted in monochrome).
	ld de, wAttrmap - wTilemap + 1
	add hl, de
	ld a, PO_PAL_BLUE
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld a, [wPO_CodeLength]
	and a
	jr nz, .editing
	ld de, .Empty
	jr .prompt
.editing
	cp PO_CODE_LENGTH
	ld de, .Editing
	jr nz, .prompt
	ld a, [wPO_Mode]
	ld de, .Search
	cp PO_MODE_ROOM
	jr nz, .prompt
	ld de, .Join
.prompt
	jmp PO_Message
.Keys:
	db " 1    2    3<NEXT> 4    5    6<NEXT> 7    8    9<NEXT>Del   0   OK@"
.Empty:
	db "Enter eight digits<NEXT>A:Pick      B:Back@"
.Editing:
	db "Enter eight digits<NEXT>A:Pick     B:Erase@"
.Search:
	db "Find a partner?<NEXT>Start:Go   B:Erase@"
.Join:
	db "Join this room?<NEXT>Start:Go   B:Erase@"
