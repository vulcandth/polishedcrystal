; Battle preview and record, using the same name cards as the lobby.
PO_ShowMatchup:
	call PO_DrawFrame
	hlcoord 1, 2
	lb bc, 8, 16
	call PO_MenuBox
	hlcoord 3, 3
	ld de, wPlayerName
	call PO_PlaceName
	hlcoord 11, 3
	ld de, wPlayerID
	call PO_PlaceID
	hlcoord 3, 8
	ld de, wOTPlayerName
	call PO_PlaceName
	hlcoord 11, 8
	ld de, wOTPlayerID
	call PO_PlaceID
	hlcoord 2, 6, wAttrmap
	call PO_LabelRow
	hlcoord 9, 6
	ld de, .Versus
	rst PlaceString
	hlcoord 7, 4
	ld de, wPartyMon1HP
	ld a, [wPartyCount]
	call .team
	hlcoord 7, 9
	ld de, wOTPartyMon1HP
	ld a, [wOTPartyCount]
	call .team
	ld de, .Starting
	call PO_Message
	ld c, 120
	jmp DelayFrames

.team
	ld b, a
	ld c, PARTY_LENGTH
.loop
	push bc
	push hl
	ld bc, wAttrmap - wTilemap
	add hl, bc
	ld [hl], PO_PAL_TEAM
	pop hl
	pop bc
	ld a, b
	and a
	ld a, PO_TILE_EMPTY
	jr z, .place
	dec b
	ld a, [de]
	inc de
	push hl
	ld h, d
	ld l, e
	or [hl]
	push bc
	ld bc, PARTYMON_STRUCT_LENGTH - 1
	add hl, bc
	ld d, h
	ld e, l
	pop bc
	pop hl
	ld a, PO_TILE_READY
	jr nz, .place
	ld a, PO_TILE_FAINTED
.place
	ld [hli], a
	dec c
	jr nz, .loop
	ret
.Versus:
	db "VS@"
.Starting:
	db "The link battle<NEXT>will begin soon!@"

PO_ShowBattleOutcome:
	call PO_DrawTarget
	hlcoord 1, 7
	lb bc, 3, 16
	call PO_MenuBox
	hlcoord 2, 8, wAttrmap
	call PO_LabelRow
	hlcoord 3, 8
	ld de, .Headings
	rst PlaceString
	ld a, BANK(sLinkBattleStats)
	call GetSRAMBank
	hlcoord 2, 10
	ld de, sLinkBattleWins
	call .score
	hlcoord 7, 10
	ld de, sLinkBattleLosses
	call .score
	hlcoord 13, 10
	ld de, sLinkBattleDraws
	call .score
	call CloseSRAM
	ld a, [wPO_BattleResult]
	dec a
	ld de, .Win
	jr z, .draw
	dec a
	ld de, .Loss
	jr z, .draw
	ld de, .Tie
.draw
	xor a
	ld [wPO_BattleResult], a
	hlcoord 1, 14
	rst PlaceString
	hlcoord 1, 16
	ld de, .Continue
	rst PlaceString
	call PO_Present
	call PO_ResetInput
.loop
	call PO_LobbyInput
	and PAD_A | PAD_B
	jr z, .loop
	ret
.score
	lb bc, 2, 4
	ld a, [de]
	and a
	jmp nz, PrintNum
	inc de
	ld a, [de]
	dec de
	cp 100
	jmp nc, PrintNum
	inc hl
	ld c, 2
	jmp PrintNum
.Win:
	db "You won!@"
.Loss:
	db "You lost…@"
.Tie:
	db "It's a draw!@"
.Headings:
	db "Win  Loss  Draw@"
.Continue:
	db "A:Back to lobby@"
