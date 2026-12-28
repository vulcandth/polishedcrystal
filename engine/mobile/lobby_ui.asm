PUSHS
SECTION "Online lobby tiles", ROMX
INCLUDE "gfx/mobile/lobby.asm"
POPS

PO_LobbyPalettes:
INCLUDE "gfx/mobile/lobby.pal"
assert @ - PO_LobbyPalettes == 8 palettes

	const_def
	const PO_PAL_GRID
	const PO_PAL_BLUE
	const PO_PAL_FADE
	const PO_PAL_MENU
	const PO_PAL_LABEL
	const PO_PAL_PHONE
	const PO_PAL_TEAM
	assert const_value == PAL_BG_TEXT

PO_InitLobby:
	xor a
	ldh [hBGMapMode], a
	call ClearSprites
	call LoadStandardFont
	call LoadFrame
	ld de, PO_LobbyGFX
	ld hl, vTiles2
	lb bc, BANK(PO_LobbyGFX), PO_NUM_LOBBY_TILES
	call Get2bpp
	ld hl, PO_LobbyPalettes
	ld de, wBGPals1
	ld bc, 8 palettes
	call FarCopyColorWRAM
	; PO_Present will switch palettes and tilemaps together. The old
	; map may still be visible while the desk reuses its tile slots.
	farjp ApplyPals

PO_Present:
	ld b, MAPS_COPY_SET_PALS
	jmp SafeCopyTilemapAtOnce

PO_DrawFrame:
	ld de, .Title
	jr PO_DrawTitledFrame
.Title:
	db "Polished Online@"

PO_DrawTitledFrame:
	; Use the same 18-column message area and user-selected frame
	; as the overworld. All mobile menus fit above it.
	push de
	call PO_DrawBackdrop
	hlcoord 1, 0
	lb bc, 2, 2
	ld a, PO_TILE_SIGNAL
	call PO_PlaceTiles
	hlcoord 4, 1
	pop de
	rst PlaceString
	jmp SpeechTextbox

PO_DrawBackdrop:
	xor a
	ldh [hBGMapMode], a
	ld hl, wTilemap
	ld bc, 2 * SCREEN_WIDTH
	ld a, PO_TILE_GRID
	rst ByteFill
	ld bc, 2 * SCREEN_WIDTH
	ld a, PO_TILE_FADE
	rst ByteFill
	ld bc, 14 * SCREEN_WIDTH
	ld a, ' '
	rst ByteFill
	ld hl, wAttrmap
	ld bc, 2 * SCREEN_WIDTH
	ld a, PO_PAL_GRID
	rst ByteFill
	ld bc, SCREEN_WIDTH
	ld a, PO_PAL_BLUE
	rst ByteFill
	ld bc, SCREEN_WIDTH
	ld a, PO_PAL_FADE
	rst ByteFill
	ld bc, 14 * SCREEN_WIDTH
	ld a, PAL_BG_TEXT
	rst ByteFill
	ret

PO_MenuBox:
	; Same parameters as Textbox. Draw the trim with the game's box
	; routine so the cursor, padding and text all use the normal grid.
	push hl
	push bc
	ld de, .Border
	call CreateBoxBorders
	pop bc
	pop hl
	ld de, wAttrmap - wTilemap
	add hl, de
	inc b
	inc b
	inc c
	inc c
	ld a, PO_PAL_MENU
	jmp FillBoxWithByte
.Border:
	db PO_TILE_NW, PO_TILE_N, PO_TILE_NE
	db PO_TILE_W, ' ', PO_TILE_E
	db PO_TILE_SW, PO_TILE_S, PO_TILE_SE

PO_PlaceTiles:
; b rows of c sequential tiles, starting at tile a
.row
	push hl
	ld d, c
.tile
	ld [hli], a
	inc a
	dec d
	jr nz, .tile
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	dec b
	jr nz, .row
	ret

PO_PlaceName:
; Never interpret link data as text commands or write beyond a row.
	ld c, PLAYER_NAME_LENGTH - 1
.loop
	ld a, [de]
	cp FIRST_REGULAR_TEXT_CHAR
	ret c
	ld [hli], a
	inc de
	dec c
	jr nz, .loop
	ret

PO_PlaceID:
	ld a, '<ID>'
	ld [hli], a
PO_PrintID:
	lb bc, PRINTNUM_LEADINGZEROS | 2, 5
	jmp PrintNum

PO_TrainerRow:
; hl = x3, de = big-endian ID followed by a fixed-width trainer name
	push hl
	push de
	inc de
	inc de
	call PO_PlaceName
	pop de
	pop hl
	ld bc, 9
	add hl, bc
	jr PO_PrintID

PO_PlaceHeadings:
	hlcoord 2, 3, wAttrmap
	call PO_LabelRow
	hlcoord 3, 3
	ld de, .Name
	rst PlaceString
	hlcoord 11, 3
	ld de, .ID
	rst PlaceString
	ret
.Name:
	db "Name@"
.ID:
	db "ID No.@"

PO_LabelRow:
	ld a, PO_PAL_LABEL
	ld bc, 16
	rst ByteFill
	ret

PO_DrawRoster:
	call PO_DrawRosterFrame
	ld a, [wPO_PeerCount]
	and a
	jmp z, .empty
	ld a, [wPO_Cursor]
	and -PO_PAGE_SIZE
	ld c, a
	ld a, [wPO_PeerCount]
	sub c
	dec a
	jr z, .single
	push bc
	hlcoord 1, 2
	lb bc, 8, 16
	call PO_MenuBox
	call PO_PlaceHeadings
	pop bc
	ld a, [wPO_PeerCount]
	sub c
	cp PO_PAGE_SIZE
	hlcoord 3, 5
	jr c, .row
	hlcoord 3, 4
.row
	ld a, [wPO_Cursor]
	cp c
	jr nz, .name
	dec hl
	ld a, '▶'
	ld [hli], a
.name
	push bc
	push hl
	ld a, c
	call PO_TrainerAt
	inc hl
	ld d, h
	ld e, l
	pop hl
	push hl
	call PO_TrainerRow
	pop hl
	pop bc
	inc c
	ld a, [wPO_PeerCount]
	cp c
	jr z, .pages
	ld a, c
	and PO_PAGE_SIZE - 1
	jr z, .pages
	ld de, 2 * SCREEN_WIDTH
	add hl, de
	jr .row
.single
	; Keep the handset and one-line card while there's only one choice.
	ld de, wPO_TargetName
	ld bc, wPO_TargetPlayerID
	call .phone_card
	ld a, '▶'
	ldcoord_a 2, 10
.pages
	ld a, [wPO_PeerCount]
	cp PO_PAGE_SIZE + 1
	jr c, .prompt
	; Draw right to left so the counter stays compact from 1/2 to 32/32.
	hlcoord 16, 11
	ld a, '▶'
	ld [hld], a
	ld a, [wPO_PeerCount]
	dec a
	call .page_number
	ld a, '/'
	ld [hld], a
	ld a, [wPO_Cursor]
	call .page_number
	ld [hl], '◀'
.prompt
	hlcoord 1, 14
	ld de, .You
	rst PlaceString
	hlcoord 6, 14
	ld de, wPlayerName
	call PO_PlaceName
	hlcoord 13, 14
	ld de, wPlayerID
	call PO_PlaceID
	hlcoord 1, 16
	ld a, [wPO_Mode]
	cp PO_MODE_LEGACY
	ld de, .Controls
	jr nz, .controls
	ld de, .LegacyControls
.controls
	rst PlaceString
	jmp PO_Present
.page_number
	assert PO_PAGE_SIZE == 4 && PO_MAX_USERS <= 99 * PO_PAGE_SIZE
	srl a
	srl a
	inc a
	ld c, 10
	call SimpleDivide
	add '0'
	ld [hld], a
	ld a, b
	and a
	ret z
	add '0'
	ld [hld], a
	ret

.empty
	ld de, wPlayerName
	ld bc, wPlayerID
	call .phone_card
	ld a, [wPO_Mode]
	cp PO_MODE_LEGACY
	ld de, .LegacyAlone
	jr z, .alone
	cp PO_MODE_ROOM
	ld de, .RoomAlone
	jr z, .alone
	ld de, .Alone
.alone
	jmp PO_Message
.phone_card
	push bc
	push de
	call PO_DrawPhone
	hlcoord 1, 9
	lb bc, 1, 16
	call PO_MenuBox
	hlcoord 3, 10
	pop de
	call PO_PlaceName
	hlcoord 11, 10
	pop de
	jmp PO_PlaceID
.You:
	db "You:@"
.Controls:
	db "A:Invite    B:Back@"
.Alone:
	db "No other Trainers.<NEXT>A:Refresh   B:Back@"
.RoomAlone:
	db "Share this code!<NEXT>A:Refresh   B:Back@"
.LegacyControls:
	db "A:Invite   B:Leave@"
.LegacyAlone:
	db "No other Trainers.<NEXT>A:Refresh  B:Leave@"

PO_DrawPhone:
	hlcoord 8, 4, wAttrmap
	lb bc, 5, 4
	ld a, PO_PAL_PHONE
	call FillBoxWithByte
	hlcoord 8, 4
	lb bc, 5, 4
	ld a, PO_TILE_PHONE
	jmp PO_PlaceTiles

PO_DrawCard:
	call PO_DrawFrame
	hlcoord 1, 2
	lb bc, 3, 16
	call PO_MenuBox
	jmp PO_PlaceHeadings

PO_DrawTarget:
	call PO_DrawCard
	hlcoord 3, 5
	ld de, wPO_TargetPlayerID
	jmp PO_TrainerRow

PO_DrawActivities:
	ld a, [wPO_Mode]
	cp PO_MODE_LINK
	jr nz, .target
	call PO_DrawPlayer
	jr .options
.target
	call PO_DrawTarget
.options
	ld de, .Battle
	ld bc, .Trade
	call PO_Options
	ld a, [wPO_Mode]
	cp PO_MODE_LINK
	ld de, .Code
	jr z, .prompt
	ld de, .Question
.prompt
	jmp PO_MenuPrompt
.Code:
	db "Pick an activity<NEXT>for the Link Code.@"
.Battle:
	db "Battle@"
.Trade:
	db "Trade@"
.Question:
	db "What would you<NEXT>like to do?@"

PO_DrawInvite:
	call PO_DrawTarget
	ld de, .Accept
	ld bc, .Decline
	call PO_Options
	ld a, [wPO_Mode]
	cp PO_MODE_LINK
	jr z, .match
	hlcoord 1, 14
	ld de, wPO_TargetName
	call PO_PlaceName
	ld de, .Wants
	rst PlaceString
	ld a, [wPO_Activity]
	cp PO_CMD_TRADEUSER
	ld de, .Trade
	jr z, .ask
	ld de, .Battle
.ask
	hlcoord 1, 16
	rst PlaceString
	jmp PO_DrawSelection
.match
	ld a, [wPO_Activity]
	cp PO_CMD_TRADEUSER
	ld de, .MatchTrade
	jr z, .confirm
	ld de, .MatchBattle
.confirm
	jmp PO_MenuPrompt
.MatchTrade:
	db "Partner found!<NEXT>Begin a trade?@"
.MatchBattle:
	db "Partner found!<NEXT>Begin a battle?@"
.Accept:
	db "Accept@"
.Decline:
	db "Decline@"
.Wants:
	db " would like@"
.Trade:
	db "to trade with you!@"
.Battle:
	db "to battle you!@"

PO_DrawPlayer:
	call PO_DrawCard
	hlcoord 3, 5
	ld de, wPlayerName
	call PO_PlaceName
	hlcoord 12, 5
	ld de, wPlayerID
	jmp PO_PrintID

PO_DrawPublicOnly:
	call PO_DrawPlayer
	ld de, .Join
	ld bc, .Leave
	call PO_Options
	ld de, .Prompt
	jr PO_MenuPrompt
.Join:
	db "Join@"
.Leave:
	db "Leave@"
.Prompt:
	db "Public lobby only.<NEXT>Join anyway?@"

PO_DrawLeave:
	call PO_DrawPlayer
	ld de, .Stay
	ld bc, .Leave
	call PO_Options
	ld de, .Lobby
	jr PO_MenuPrompt
.Stay:
	db "Stay@"
.Leave:
	db "Leave@"
.Lobby:
	db "Leave Polished<NEXT>Online?@"

PO_Options:
; de = first option, bc = second, each at most nine characters.
	push bc
	push de
	hlcoord 4, 7
	lb bc, 3, 10
	call PO_MenuBox
	pop de
	hlcoord 6, 8
	rst PlaceString
	pop de
	hlcoord 6, 10
	rst PlaceString
	ret

PO_MenuPrompt:
	call PO_PrintMessage
PO_DrawSelection:
	ld a, ' '
	ldcoord_a 5, 8
	ldcoord_a 5, 10
	ld a, [wPO_Choice]
	and a
	hlcoord 5, 8
	jr z, .cursor
	hlcoord 5, 10
.cursor
	ld [hl], '▶'
	jmp PO_Present

PO_DrawWaiting:
	call PO_DrawTarget
	ld de, .Waiting
	jr PO_DrawTimer
.Waiting:
	db "Waiting for a<NEXT>reply…    B:Cancel@"

PO_DrawTimer:
	call PO_PrintMessage
	hlcoord 2, 8
	lb bc, 1, 14
	call PO_MenuBox
	hlcoord 3, 9
	ld de, .Time
	rst PlaceString
	jr PO_DrawCountdown
.Time:
	db "Time left   s@"

PO_DrawCountdown:
	hlcoord 13, 9
	ld [hl], ' ' ; erase the tens digit when going from 10 to 9
	ld de, wPO_WaitSeconds
	lb bc, 1, 2
	call PrintNum
	jmp PO_Present

PO_ShowLoading:
	call PO_DrawTarget
	ld de, .Loading
	jr PO_Message
.Loading:
	db "Receiving party<NEXT>data…@"

PO_ShowJoining:
	ld a, [wMobileService]
	and a
	jr z, .lobby
	ld de, .Corner
	jmp TC_Wait
.Corner:
	db "Connecting…<NEXT>Please wait.@"
.lobby
	call PO_DrawFrame
	call PO_DrawPhone
	ld de, .Joining
	jr PO_Message
.Joining:
	db "Joining the lobby.<NEXT>Please wait…@"

PO_Message:
	call PO_PrintMessage
	jmp PO_Present

PO_PrintMessage:
	; Standard 18-column speech frame. <NEXT> moves to the second line.
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY
	rst PlaceString
	ret

PO_ShowClosed:
	ld de, .Closed
	jmp PO_Notice
.Closed:
	db "The lobby is full<NEXT>or closed.@"

PO_ShowOffline:
	ld de, .Offline
	jmp PO_Notice
.Offline:
	db "The connection<NEXT>was lost.@"

PO_ShowTimeout:
	ld de, .Timeout
	jmp PO_Notice
.Timeout:
	db "There was no<NEXT>reply.@"

PO_ShowError:
	cp PO_ERROR_NO_LEAD + 1
	jr c, .lookup
	xor a
.lookup
	ld hl, .Errors
	call GetNthString
	ld d, h
	ld e, l
	jmp PO_Notice
.Errors:
	db "The link was<NEXT>interrupted.@"
	db "The server didn't<NEXT>know that request.@"
	db "The other Trainer<NEXT>has left.@"
	db "Please check the<NEXT>party data.@"
	db "The game versions<NEXT>don't match.@"
	db "The invitation<NEXT>has expired.@"
	db "That Trainer is<NEXT>busy right now.@"
	db "The other Trainer<NEXT>said no.@"
	db "The battle fell<NEXT>out of sync.@"
	db "The link timed<NEXT>out.@"
	db "The invitation<NEXT>was withdrawn.@"
	db "The other Trainer<NEXT>ended the trade.@"
	db "The other Trainer<NEXT>ended the battle.@"
	db "Each team needs a<NEXT>fit #mon.@"

PO_Notice:
	push de
	call PO_DrawFrame
	call PO_DrawPhone
	pop de
	call PO_Message
PO_NoticeWait:
	call PO_ResetInput
	ld c, 150
.loop
	push bc
	call PO_LobbyInput
	pop bc
	and PAD_A | PAD_B
	ret nz
	dec c
	jr nz, .loop
	ret
