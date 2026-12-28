; Reuse the lobby's tile grid, palettes, cursor, frame and speech window.
TC_Frame:
	ld de, .Title
	jmp PO_DrawTitledFrame
.Title:
	db "Trade Corner@"

TC_Panel:
	ld b, 8
TC_PanelRows:
	push de
	push bc
	call TC_Frame
	pop bc
	hlcoord 1, 2
	ld c, 16
	call PO_MenuBox
	hlcoord 2, 3, wAttrmap
	call PO_LabelRow
	hlcoord 3, 3
	pop de
	rst PlaceString
	ret

TC_ConfirmLink:
	call TC_Frame
	hlcoord 1, 2
	lb bc, 3, 16
	call PO_MenuBox
	hlcoord 2, 3, wAttrmap
	call PO_LabelRow
	hlcoord 3, 3
	ld de, .Heading
	rst PlaceString
	hlcoord 3, 5
	ld de, wPlayerName
	call PO_PlaceName
	hlcoord 11, 5
	ld de, wPlayerID
	call PO_PlaceID
	ld de, .Link
	jmp TC_Confirm
.Heading:
	db "Website pairing@"
.Link:
	db "Get a key online.<NEXT>Link this save?@"

TC_EnterKey:
	; The four rows match the four groups on the website. B at the
	; beginning cancels. Start is deliberately separate from A.
	call PO_ResetInput
	xor a
	ld [wPO_Key], a
	ld [wPO_CodeLength], a
.draw
	call TC_DrawKey
.wait
	call PO_LobbyInput
	bit B_PAD_B, a
	jr nz, .erase
	bit B_PAD_START, a
	jr nz, .submit
	bit B_PAD_A, a
	jr nz, .pick
	and PAD_CTRL_PAD
	jr z, .wait
	ld b, a
	ld a, [wPO_Key]
	bit B_PAD_DOWN, b
	jr nz, .down
	bit B_PAD_UP, b
	jr nz, .up
	ld c, a
	bit B_PAD_LEFT, b
	jr z, .right
	sub 2
.right
	inc a
	; Wrap within the four columns of the current row.
	xor c
	and 3
	xor c
	jr .set
.up
	sub 8
.down
	add 4
	and 15
.set
	ld [wPO_Key], a
	jr .draw
.erase
	ld hl, wPO_CodeLength
	ld a, [hl]
	and a
	ret z
	dec [hl]
	jr .draw
.pick
	ld hl, wPO_CodeLength
	ld a, [hl]
	cp 32
	jr nc, .wait
	inc [hl]
	ld c, a
	srl a
	ld e, a
	ld d, 0
	ld hl, wTC_Secret
	add hl, de
	bit 0, c
	ld a, [wPO_Key]
	jr z, .high
	ld b, a
	ld a, [hl]
	and $f0
	or b
	ld [hl], a
	jr .draw
.high
	swap a
	ld [hl], a
	jr .draw
.submit
	ld a, [wPO_CodeLength]
	cp 32
	jr nz, .wait
	or 1
	ret

TC_DrawKey:
	ld de, .Pair
	call TC_Panel
	hlcoord 3, 4
	ld de, .Keys
	rst PlaceString
	ld a, [wPO_Key]
	ld c, a
	and $c
	rrca
	hlcoord 2, 4
	ld de, SCREEN_WIDTH
	ld b, a
	ld a, c
	and 3
	add a
	ld c, a
	ld a, b
	ld b, 0
	add hl, bc
	ld b, d
	ld c, e
	rst AddNTimes
	ld [hl], '▶'
	ld a, [wPO_CodeLength]
	ld b, a
	ld c, 0
	push bc
	hlcoord 10, 4, wAttrmap
	lb bc, 7, 8
	ld a, PO_PAL_LABEL
	call FillBoxWithByte
	pop bc
	hlcoord 10, 4
	ld de, wTC_Secret
.char
	ld a, c
	cp b
	ld a, '-'
	jr nc, .put
	ld a, [de]
	bit 0, c
	jr nz, .low
	swap a
.low
	and $f
	cp 10
	jr nc, .letter
	add '0'
	jr .put
.letter
	add 'A' - 10
.put
	ld [hli], a
	bit 0, c
	jr z, .next
	inc de
.next
	inc c
	ld a, c
	cp 32
	jr z, .done
	and 7
	jr nz, .char
	push bc
	ld bc, 2 * SCREEN_WIDTH - 8
	add hl, bc
	pop bc
	jr .char
.done
	ld a, b
	cp 32
	ld de, .Input
	jr nz, .prompt
	ld de, .Submit
.prompt
	jmp PO_Message
.Pair:
	db "Pair Game Boy@"
.Keys:
	db "0 1 2 3<NEXT>4 5 6 7<NEXT>8 9 A B<NEXT>C D E F@"
.Input:
	db "Enter website key.<NEXT>A:Pick     B:Erase@"
.Submit:
	db "Check all 4 rows.<NEXT>Start:Go   B:Erase@"

TC_PickAction:
	ld a, [wMobileService]
	cp MOBILE_SERVICE_WONDER
	ld a, TC_WONDER
	jr z, .store
	ld de, .Account
	ld b, 9
	call TC_PanelRows
	hlcoord 12, 3
	ld de, wTC_Account
	call PO_PrintID
	hlcoord 3, 5
	ld de, .Choices
	rst PlaceString
	ld hl, wTC_Help
	ld a, HIGH(.Help)
	ld [hli], a
	ld [hl], LOW(.Help)
	ld a, 4
	ld bc, 2 * SCREEN_WIDTH
	hlcoord 2, 5
	call TC_Select
	ret z
	ld a, [wTC_Selection]
	cp 3 ; Cancel
	ret z
	inc a ; TC_GTS, TC_SEARCH or TC_BROWSE
.store
	ld [wTC_Action], a
	or 1
	ret
.Account:
	db "Account №@"
.Choices:
	db "GTS Deposit<NEXT>GTS Search<NEXT>GTS Browse<NEXT>Cancel@"
.Help:
	db "Request a #mon.<NEXT>A:Choose    B:Back@"
	db "Find a species.<NEXT>A:Choose    B:Back@"
	db "All open offers.<NEXT>A:Choose    B:Back@"
	db "Leave the<NEXT>Trade Corner.@"

TC_Select:
; a = rows, hl = first cursor, bc = distance. B returns z without carry.
	push af
	push bc
	push hl
	call PO_ResetInput
	xor a
	ld [wTC_Selection], a
.draw
	pop hl
	pop bc
	pop af
	push af
	push bc
	push hl
	ld a, [wTC_Selection]
	rst AddNTimes
	ld [hl], '▶'
	push hl
	ld a, [wTC_Help]
	and a
	jr z, .display
	; The GTS action menu needs one extra row for its fourth choice.
	hlcoord 0, 13
	lb bc, 3, SCREEN_WIDTH - 2
	call Textbox
	ld hl, wTC_Help
	ld a, [hli]
	ld l, [hl]
	ld h, a
	ld a, [wTC_Selection]
	call GetNthString
	ld d, h
	ld e, l
	call PO_PrintMessage
.display
	call PO_Present
.wait
	call PO_LobbyInput
	and PAD_UP | PAD_DOWN | PAD_B | PAD_A
	jr z, .wait
	pop hl
	ld [hl], ' '
	pop hl
	pop bc
	ld d, a
	pop af
	ld e, a
	bit B_PAD_B, d
	jr nz, .cancel
	bit B_PAD_A, d
	jr nz, .chosen
	push af
	push bc
	push hl
	ld a, [wTC_Selection]
	bit B_PAD_DOWN, d
	jr nz, .down
	and a
	jr nz, .up
	ld a, e
.up
	dec a
	jr .store
.down
	inc a
	cp e
	jr c, .store
	xor a
.store
	ld [wTC_Selection], a
	jr .draw
.cancel
	xor a
	ret
.chosen
	or 1
	ret

TC_PickParty:
	ld de, .Title
	call TC_Panel
	xor a
.row
	ld [wTC_Slot], a
	ld hl, wPartyMonNicknames
	ld bc, MON_NAME_LENGTH
	rst AddNTimes
	ld d, h
	ld e, l
	hlcoord 3, 5
	ld a, [wTC_Slot]
	ld bc, SCREEN_WIDTH
	rst AddNTimes
	push hl
	ld c, MON_NAME_LENGTH - 1
.name
	ld a, [de]
	cp FIRST_REGULAR_TEXT_CHAR
	jr c, .level
	ld [hli], a
	inc de
	dec c
	jr nz, .name
.level
	ld a, [wTC_Slot]
	ld hl, wPartyMon1Level
	call GetPartyLocation
	ld d, h
	ld e, l
	pop hl
	ld bc, 11
	add hl, bc
	call TC_Level
	ld hl, wTC_Slot
	inc [hl]
	ld a, [wPartyCount]
	cp [hl]
	ld a, [hl]
	jr nz, .row
	ld de, .Help
	call PO_PrintMessage
	xor a
	ld [wTC_Help], a
	ld a, [wPartyCount]
	ld bc, SCREEN_WIDTH
	hlcoord 2, 5
	call TC_Select
	ret z
	ld a, [wTC_Selection]
	ld [wTC_Slot], a
	ld [wCurPartyMon], a
	; Check before drawing Have. In particular, never reveal an Egg's
	; species or offer Teala's event Pichu. The server checks again.
	ld a, MON_ITEM
	call GetPartyParamLocationAndValue
	and a
	jr nz, .item
	ld a, MON_FORM
	call GetPartyParamLocationAndValue
	bit MON_IS_EGG_F, a
	jr nz, .ineligible
	and SPECIESFORM_MASK
	cp PICHU_SPIKY_EARED_FORM
	jr nz, .eligible
	ld a, MON_SPECIES
	call GetPartyParamLocationAndValue
	cp LOW(PICHU)
	jr z, .ineligible
.eligible
	ld a, [wTC_Action]
	cp TC_SEARCH
	jr nz, .health
	call TC_MatchesRequest
	jr z, .health
	ld de, .Mismatch
	jr .notice
.health
	; Apply the same last-healthy-Pokémon rule as the Day Care.
	farcall CheckCurPartyMonFainted
	ret nc
	ld de, .LastHealthy
	jr .notice
.ineligible
	ld de, .CannotTrade
	jr .notice
.item
	ld de, .HeldItem
.notice
	call TC_Notice
	jmp TC_PickParty
.LastHealthy:
	db "Keep one healthy<NEXT>#mon with you.@"
.CannotTrade:
	db "That #mon can't<NEXT>be deposited.@"
.HeldItem:
	db "Remove its held<NEXT>item first.@"
.Mismatch:
	db "Wrong species or<NEXT>gender for offer.@"
.Title:
	db "Choose #mon@"
.Help:
	db "No Eggs or items.<NEXT>A:Choose    B:Back@"

TC_MatchesRequest:
	; Reject a bad choice before asking to trade. The server still
	; checks the exact listing when it stages this party member.
	ld a, MON_SPECIES
	call GetPartyParamLocationAndValue
	ld [wCurPartySpecies], a
	ld hl, wTC_Ask + 1
	cp [hl]
	ret nz
	ld a, MON_FORM
	call GetPartyParamLocationAndValue
	and EXTSPECIES_MASK
	swap a
	rrca
	ld hl, wTC_Ask
	cp [hl]
	ret nz
	ld a, [wTC_Filter]
	and a
	ret z ; Either
	xor a
	ld [wMonType], a ; party
	farcall GetGender
	ld a, 3 ; genderless
	jr c, .compare
	ld a, 1 ; male
	jr nz, .compare
	inc a ; female
.compare
	ld hl, wTC_Filter
	cp [hl]
	ret

; The Have/Want screens temporarily borrow the mobile lobby's tile slots.
; Preserve the input result and restore the normal desk before any notices.
TC_PickSpecies:
	farcall TC_SelectWanted
	jr TC_RestoreDesk

TC_ShowCard:
	farcall TC_ViewCard
	jr TC_RestoreDesk

TC_ConfirmOffer:
	farcall TC_ReviewOffer
	jr TC_RestoreDesk

TC_ConfirmWithdraw:
	farcall TC_ReviewWithdrawal
TC_RestoreDesk:
	push af
	push bc ; preserve the server signal on a failed search
	call ClearBGPalettes
	call PO_InitLobby
	pop bc
	pop af
	ret

TC_Level:
	ld a, '<LV>'
	ld [hli], a
	lb bc, 1, 3
	jmp PrintNum

TC_Confirm:
	push de
	call PO_ResetInput
	ld de, .No
	ld bc, .Yes
	call PO_Options
	pop de
	call PO_MenuPrompt
	call PO_PickOption
	jr c, TC_Cancel
	ld a, [wPO_Choice]
	and a
	ret
.No:
	db "No@"
.Yes:
	db "Yes@"

TC_Cancel:
	xor a
	ret

TC_Received:
	call TC_Frame
	call PO_DrawPhone
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMonNicknames
	ld bc, MON_NAME_LENGTH
	rst AddNTimes
	ld d, h
	ld e, l
	hlcoord 1, 14
	rst PlaceString
	hlcoord 1, 16
	ld de, .Message
	rst PlaceString
	call PO_Present
	call PO_ResetInput
.wait
	call PO_LobbyInput
	and PAD_A | PAD_B
	jr z, .wait
	ret
.Message:
	db "joined your party!@"
