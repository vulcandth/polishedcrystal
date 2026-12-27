; Reuse the lobby's tile grid, palettes, cursor, frame and speech window.
TC_Frame:
	ld de, .Title
	jmp PO_DrawTitledFrame
.Title:
	db "Trade Corner@"

TC_Panel:
	push de
	call TC_Frame
	hlcoord 1, 2
	lb bc, 8, 16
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
	ld de, .Account
	call TC_Panel
	hlcoord 12, 3
	ld de, wTC_Account
	call PO_PrintID
	hlcoord 3, 5
	ld de, .Choices
	rst PlaceString
	ld de, .Help
	call TC_Three
	ret z
	ld a, [wTC_Selection]
	ld [wTC_Action], a
	or 1
	ret
.Account:
	db "Account №@"
.Choices:
	db "Wonder Trade<NEXT>GTS Deposit<NEXT>GTS Search@"
.Help:
	db "Get a surprise!<NEXT>A:Choose    B:Back@"
	db "Request a #mon.<NEXT>A:Choose    B:Back@"
	db "Browse GTS offers.<NEXT>A:Choose    B:Back@"

TC_Three:
	ld a, d
	ld [wTC_Help], a
	ld a, e
	ld [wTC_Help + 1], a
	ld a, 3
	ld bc, 2 * SCREEN_WIDTH
	hlcoord 2, 5
	; fallthrough
	jr TC_Select
TC_SelectParty:
	xor a
	ld [wTC_Help], a
	ld a, [wPartyCount]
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
	call SpeechTextbox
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
	ld bc, SCREEN_WIDTH
	hlcoord 2, 5
	call TC_SelectParty
	ret z
	ld a, [wTC_Selection]
	ld [wTC_Slot], a
	or 1
	ret
.Title:
	db "Choose #mon@"
.Help:
	db "No eggs or items.<NEXT>A:Choose    B:Back@"

TC_PickSpecies:
	call PO_ResetInput
	ld hl, 1
.draw
	ld a, h
	ld [wTC_Dex], a
	ld a, l
	ld [wTC_Dex + 1], a
	; The Pokédex skips the egg and the unused ID at $100.
	ld a, h
	and a
	jr nz, .extended
	ld a, l
	cp EGG
	jr c, .species
.extended
	inc hl
	inc hl
.species
	ld a, h
	ld [wTC_Wanted], a
	ld a, l
	ld [wTC_Wanted + 1], a
	ld de, .Title
	call TC_Panel
	hlcoord 12, 3
	ld a, '№'
	ld [hli], a
	ld de, wTC_Dex
	lb bc, PRINTNUM_LEADINGZEROS | 2, 3
	call PrintNum
	hlcoord 3, 6
	ld [hl], '◀'
	hlcoord 16, 6
	ld [hl], '▶'
	hlcoord 5, 6
	ld de, wTC_Wanted
	call TC_Name
	hlcoord 3, 9
	ld de, .Scroll
	rst PlaceString
	ld de, .Help
	call PO_Message
.wait
	call PO_LobbyInput
	bit B_PAD_B, a
	jmp nz, TC_Cancel
	bit B_PAD_A, a
	jr nz, .chosen
	ld de, 1
	bit B_PAD_DOWN, a
	jr nz, .step
	ld de, -1
	bit B_PAD_UP, a
	jr nz, .step
	ld de, 10
	bit B_PAD_RIGHT, a
	jr nz, .step
	ld de, -10
	bit B_PAD_LEFT, a
	jr nz, .step
	ld de, 50
	bit B_PAD_SELECT, a
	jr z, .wait
.step
	ld hl, wTC_Dex
	ld a, [hli]
	ld l, [hl]
	ld h, a
	add hl, de
	ld a, h
	or l
	jr z, .wrap
	bit 7, h
	jr nz, .wrap
	ld de, -NUM_POKEMON - 1
	add hl, de
	jr c, .overflow
	ld de, NUM_POKEMON + 1
	add hl, de
	jmp .draw
.overflow
	inc hl
	jmp .draw
.wrap
	ld de, NUM_POKEMON
	add hl, de
	jmp .draw
.chosen
	or 1
	ret
.Title:
	db "Wanted@"
.Scroll:
	db "▲▼ 1    ◀▶ 10@"
.Help:
	db "Select:Skip 50<NEXT>A:Choose    B:Back@"

TC_Name:
; de = big-endian server species. hl = destination.
	call TC_SpeciesForm
	ld a, c
	ld [wNamedObjectIndex], a
	ld a, b
	ld [wNamedObjectIndex + 1], a
	call GetPokemonName
	rst PlaceString
	ret

TC_SpeciesForm:
	ld a, [de]
	and 1
	swap a
	add a
	inc a
	ld b, a
	inc de
	ld a, [de]
	ld c, a
	ret

TC_PickGender:
	ld de, wTC_Wanted
	call TC_SpeciesForm
	call GetGenderRatio
	ld a, c
	and a
	jr z, .skip
	cp GENDER_F100
	jr nc, .skip
	ld de, .Title
	call TC_Panel
	hlcoord 3, 5
	ld de, .Choices
	rst PlaceString
	ld de, .Help
	call TC_Three
	ret z
	ld a, [wTC_Selection]
	ld [wTC_Preference], a
.skip
	or 1
	ret
.Title:
	db "Wanted gender@"
.Choices:
	db "Either<NEXT>Male ♂<NEXT>Female ♀@"
.Help:
	db "Any gender.<NEXT>A:Choose    B:Back@"
	db "Male only.<NEXT>A:Choose    B:Back@"
	db "Female only.<NEXT>A:Choose    B:Back@"

TC_ShowListing:
	ld de, .Heading
	call TC_Card
	ld de, .Help
	call PO_Message
	call PO_ResetInput
.wait
	call PO_LobbyInput
	bit B_PAD_B, a
	jmp nz, TC_Cancel
	and PAD_A | PAD_RIGHT
	jr z, .wait
	ret
.Heading:
	db "GTS offer@"
.Help:
	db "Right:Next offer<NEXT>A:Trade     B:Back@"

TC_ShowStatus:
	ld de, .Waiting
	ld a, [wTC_Status]
	cp TC_WAITING
	jr z, .draw
	ld de, .Ready
	cp TC_MATCHED
	jr z, .draw
	ld de, .Returned
.draw
	call TC_Card
	ld a, [wTC_Status]
	cp TC_WAITING
	ld de, .Withdraw
	jr z, .prompt
	ld de, .Collect
.prompt
	call PO_Message
	call PO_ResetInput
.wait
	call PO_LobbyInput
	bit B_PAD_B, a
	jmp nz, TC_Cancel
	and PAD_A
	jr z, .wait
	ret
.Waiting:
	db "Waiting…@"
.Ready:
	db "Trade ready!@"
.Returned:
	db "Offer ended@"
.Withdraw:
	db "Still searching.<NEXT>A:Cancel    B:Exit@"
.Collect:
	db "Ready for pickup.<NEXT>A:Collect   B:Back@"

TC_Level:
	ld a, '<LV>'
	ld [hli], a
	lb bc, 1, 3
	jmp PrintNum

TC_Card:
	call TC_Panel
	; Four two-by-two badges for listings, pending, ready and returned.
	ld a, [wTC_Status]
	add a
	add a
	add PO_TILE_CORNER
	hlcoord 17, 0
	lb bc, 2, 2
	call PO_PlaceTiles
	hlcoord 3, 5
	ld de, wTC_Species
	call TC_Name
	hlcoord 13, 5
	ld a, [wTC_Gender]
	call TC_Gender
	hlcoord 14, 5
	ld de, wTC_Level
	call TC_Level
	hlcoord 2, 7, wAttrmap
	call PO_LabelRow
	hlcoord 3, 7
	ld de, .Ask
	rst PlaceString
	ld de, wTC_Ask
	ld a, [wTC_Filter]
	hlcoord 3, 9
	jr TC_ShowRequest
.Ask:
	db "In exchange for@"

TC_ShowRequest:
	push af
	ld a, [de]
	ld b, a
	inc de
	ld a, [de]
	dec de
	or b
	jr z, TC_Gender.wonder
	push hl
	call TC_Name
	pop hl
	ld bc, 11
	add hl, bc
	pop af
	; fallthrough
TC_Gender:
	dec a
	jr z, .male
	dec a
	ret nz
	ld [hl], '♀'
	ret
.male
	ld [hl], '♂'
	ret
.wonder
	pop af
	ld de, .Surprise
	rst PlaceString
	ret
.Surprise:
	db "A surprise!@"

TC_ConfirmOffer:
	ld de, .Title
	call PO_DrawTitledFrame
	hlcoord 1, 2
	lb bc, 3, 16
	call PO_MenuBox
	hlcoord 2, 3, wAttrmap
	call PO_LabelRow
	ld a, [wTC_Slot]
	ld bc, NAME_LENGTH
	ld hl, wPartyMonNicknames
	rst AddNTimes
	ld d, h
	ld e, l
	hlcoord 3, 3
	rst PlaceString
	hlcoord 3, 5
	ld de, wTC_Wanted
	ld a, [wTC_Preference]
	call TC_ShowRequest
	ld de, .Ask
	jr TC_Confirm
.Title:
	db "Trade for…@"
.Ask:
	db "Save and deposit<NEXT>this #mon?@"

TC_ConfirmWithdraw:
	call TC_Frame
	hlcoord 4, 4
	ld de, wTC_Species
	call TC_Name
	ld de, .Ask
	jr TC_Confirm
.Ask:
	db "Cancel trade and<NEXT>take it back?@"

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
