; Goldenrod Trade Corner's Have/Want screen. Both deposit and search use
; the full Polished Pokédex, even when the player hasn't seen a species.
PUSHS
SECTION "Trade Corner selection", ROMX

DEF TC_LIST_ROWS EQU 4
DEF TC_LIST_Y EQU 8
DEF TC_HAVE_TILE EQU $40
DEF TC_WANT_TILE EQU TC_HAVE_TILE + 4
DEF TC_BADGE_TILE EQU TC_WANT_TILE + 4
; Keep the two search icons intact while a result loads its own pair.
DEF TC_QUESTION_TILE EQU TC_BADGE_TILE + 4
DEF TC_FILTER_TILE EQU TC_QUESTION_TILE + 4
DEF TC_HAVE_PAL EQU 3
DEF TC_WANT_PAL EQU 4
DEF TC_QUESTION_PAL EQU 5
DEF TC_FILTER_PAL EQU 6
DEF TC_NUM_BG_PALS EQU TC_FILTER_PAL + 1

TC_LoadHaveWant::
	call ClearBGPalettes
	call ClearSprites
	xor a
	ldh [hBGMapMode], a
	ld de, TC_HaveWantGFX
	ld hl, vTiles2
	lb bc, BANK(TC_HaveWantGFX), (TC_HaveWantGFX.end - TC_HaveWantGFX) / TILE_SIZE
	call Get2bpp
	ld de, TC_SelectGFX
	ld hl, vTiles0
	lb bc, BANK(TC_SelectGFX), 5
	call Get2bpp
	ld hl, TC_HaveWantPals
	ld de, wBGPals1
	ld bc, TC_NUM_BG_PALS palettes
	call FarCopyColorWRAM
	ld hl, TC_HaveWantPals + TC_NUM_BG_PALS palettes
	ld de, wOBPals1
	ld bc, 3 palettes
	call FarCopyColorWRAM
	; fallthrough
TC_ResetFrame:
	farcall PO_ResetInput
	jmp TC_TradeFrame

TC_SelectWanted::
	call TC_LoadHaveWant
	xor a
	ld [wTC_Dex], a
	ld [wTC_Dex + 1], a
	ld [wTC_Preference], a
	ld a, [wTC_Action]
	cp TC_SEARCH
	jr z, .search
	call TC_DrawHave
	jr .draw
.search
	; Browsing doesn't commit a party slot until the offer is selected.
	ld de, vTiles2 tile TC_QUESTION_TILE
	call TC_Question
	call TC_SearchTitle
.draw
	call TC_DrawList
.wait
	farcall PO_LobbyInput
	bit B_PAD_B, a
	jr nz, .cancel
	bit B_PAD_A, a
	jr nz, .choose
	ld de, 1
	bit B_PAD_DOWN, a
	jr nz, .step
	ld de, -1
	bit B_PAD_UP, a
	jr nz, .step
	ld de, TC_LIST_ROWS
	bit B_PAD_RIGHT, a
	jr nz, .step
	ld de, -TC_LIST_ROWS
	bit B_PAD_LEFT, a
	jr nz, .step
	ld de, 50
	bit B_PAD_SELECT, a
	jr z, .wait
.step
	call TC_ReadIndex
	add hl, de
	bit 7, h
	jr nz, .wrap
	ld de, -NUM_POKEMON
	add hl, de
	jr c, .store
.wrap
	ld de, NUM_POKEMON
	add hl, de
.store
	ld a, l
	ld [wTC_Dex], a
	ld a, h
	ld [wTC_Dex + 1], a
	jr .draw
.choose
	call TC_PickGender
	jr z, .draw
	or 1
	ret
.cancel
	xor a
	ret

TC_SearchTitle:
	hlcoord 1, 2
	ld de, .Search
	rst PlaceString
	jmp TC_QuestionMini
.Search:
	db "GTS Search@"

TC_TradeFrame:
	ld hl, TC_HaveWantTilemap
	ld de, wTilemap
	ld bc, SCREEN_AREA
	rst CopyBytes
	ld hl, wAttrmap
	ld bc, SCREEN_AREA
	xor a
	rst ByteFill
	hlcoord 1, 6, wAttrmap
	lb bc, 11, 5
	ld a, 1
	call FillBoxWithByte
	hlcoord 1, 1
	lb bc, 4, 17
	call TC_BlackPanel
	hlcoord 1, 4
	ld de, .Want
	rst PlaceString
	ret
.Want:
	db "Want@"

TC_ClearDetails:
	hlcoord 7, 7
	lb bc, 9, 11
	; fallthrough
TC_BlackPanel:
	push hl
	push bc
	call ClearBox
	pop bc
	pop hl
	ld de, wAttrmap - wTilemap
	add hl, de
	ld a, 2
	jmp FillBoxWithByte

TC_DrawHave:
	hlcoord 1, 2
	ld de, .Have
	rst PlaceString
	ld a, [wTC_Slot]
	ld [wCurPartyMon], a
	ld hl, wPartyMon1Species
	call GetPartyLocation
	ld a, [hl]
	ld [wCurPartySpecies], a
	ld c, a
	ld de, MON_FORM
	add hl, de
	ld a, [hld]
	and SPECIESFORM_MASK
	ld b, a
	ld a, [hl] ; shininess
	push af
	push bc
	hlcoord 8, 2
	call TC_PrintSpecies
	xor a
	ld [wMonType], a
	farcall GetGender
	jr c, .icon
	ld a, '♂'
	jr nz, .gender
	ld a, '♀'
.gender
	hlcoord 6, 2
	ld [hl], a
.icon
	pop bc
	pop af
	ld de, vTiles2 tile TC_HAVE_TILE
	ld hl, wBGPals1 palette TC_HAVE_PAL + 2
	call TC_Mini
	jr TC_HaveMini
.Have:
	db "Have@"

TC_Question:
	ld hl, QuestionEmote
	lb bc, BANK(QuestionEmote), 4
	jmp DecompressRequest2bpp

TC_Mini:
; bc = form and species, a = shiny flags, de = VRAM, hl = palette colors
	push de
	push bc
if !DEF(MONOCHROME)
	push hl
	farcall GetMonPalInBCDE
	pop hl
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld a, c
	ld [hli], a
	ld a, b
	ld [hli], a
	ld a, e
	ld [hli], a
	ld [hl], d
	pop af
	ldh [rWBK], a
endc
	pop bc
	farcall LoadMiniForSpeciesAndForm
	ld h, d
	ld l, e
	pop de
	ld c, 4 ; first frame
	jmp DecompressRequest2bpp

TC_HaveMini:
	hlcoord 1, 13
	ld a, TC_HAVE_TILE
	ld d, TC_HAVE_PAL
	jr TC_PlaceMini

TC_QuestionMini:
	hlcoord 1, 13
	ld a, TC_QUESTION_TILE
	ld d, TC_QUESTION_PAL
	jr TC_PlaceMini

TC_DrawFilterMini:
	xor a
	ld de, vTiles2 tile TC_FILTER_TILE
	ld hl, wBGPals1 palette TC_FILTER_PAL + 2
	call TC_Mini
	; fallthrough
TC_FilterMini:
	ld a, TC_FILTER_TILE
	ld d, TC_FILTER_PAL
	jr TC_PlaceWant

TC_WantMini:
	ld a, TC_WANT_TILE
	ld d, TC_WANT_PAL
TC_PlaceWant:
	hlcoord 4, 6
TC_PlaceMini:
	push hl
	push de
	lb bc, 2, 2
	farcall PO_PlaceTiles
	pop de
	pop hl
	ld a, d
	ld de, wAttrmap - wTilemap
	add hl, de
	lb bc, 2, 2
	jmp FillBoxWithByte

TC_ReadIndex:
	ld hl, wTC_Dex
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

TC_Alphabetical:
; Convert the zero-based index in hl to the game's form/species pair.
	add hl, hl
	ld bc, AlphabeticalPokedexOrder
	add hl, bc
	ld a, BANK(AlphabeticalPokedexOrder)
	call GetFarWord
	ld a, h
	or PLAIN_FORM
	ld b, a
	ld c, l
	ret

TC_PrintSpecies:
	ld a, c
	ld [wNamedObjectIndex], a
	ld a, b
	ld [wNamedObjectIndex + 1], a
	call GetPokemonName
	rst PlaceString
	ret

TC_DrawList:
	call TC_ClearDetails
	call TC_ReadIndex
	push hl
	call TC_Alphabetical
	; The wire format stores the extended species bit in the high byte.
	ld a, b
	and EXTSPECIES_MASK
	swap a
	rrca
	ld [wTC_Wanted], a
	ld a, c
	ld [wTC_Wanted + 1], a
	push bc
	hlcoord 8, 4
	lb bc, 1, 10
	call ClearBox
	pop bc
	push bc
	hlcoord 8, 4
	call TC_PrintSpecies
	pop bc
	call TC_DrawFilterMini
	pop hl
	call TC_Scrollbar
	; Keep the cursor on the third line except at either end of the list.
	ld a, 2
	ld bc, -2
	add hl, bc
	jr c, .check_end
	ld bc, 2
	add hl, bc
	ld a, l
	ld hl, 0
	jr .rows
.check_end
	ld bc, -(NUM_POKEMON - TC_LIST_ROWS + 1)
	add hl, bc
	jr nc, .restore
	inc a
	dec hl
.restore
	ld bc, NUM_POKEMON - TC_LIST_ROWS + 1
	add hl, bc
.rows
	ld [wTC_Selection], a
	ld b, 0
.row
	push hl
	push bc
	call TC_Alphabetical
	pop de ; d = row
	push de
	call TC_ListRow
	pop bc
	pop hl
	inc hl
	inc b
	ld a, b
	cp TC_LIST_ROWS
	jr c, .row
	call TC_Brackets
	; fallthrough

TC_Present:
	farcall ApplyPals
	farjp PO_Present

TC_ListRow:
; d = visible row, bc = form/species. One sprite per caught marker.
	push de
	push bc
	ld a, d
	hlcoord 8, TC_LIST_Y
	ld bc, 2 * SCREEN_WIDTH
	rst AddNTimes
	pop bc
	push bc
	call TC_PrintSpecies
	pop bc
	call CheckCaughtMon
	pop de
	ld a, d
	jr z, .not_caught
	swap a
	add TC_LIST_Y * TILE_WIDTH + 16
	jr .mark
.not_caught
	xor a ; hide the ball
.mark
	ld e, a
	ld a, d
	ld hl, wShadowOAMSprite13
	ld bc, OBJ_SIZE
	rst AddNTimes
	ld a, e
	ld [hli], a
	ld a, 7 * TILE_WIDTH + 8
	ld [hli], a
	ld a, 4
	ld [hli], a
	ld [hl], 2
	ret

TC_Scrollbar:
; Linearly map the entire Pokédex to the 116-pixel track.
	push hl
	ld b, h
	ld c, l
	ld hl, 0
	ld a, 116
	rst AddNTimes
	assert (NUM_POKEMON - 1) * 116 < $10000
	ld bc, -(NUM_POKEMON - 1)
	ld a, 8 + 16 - 1
.divide
	inc a
	add hl, bc
	jr c, .divide
	ld hl, wShadowOAMSprite12
	ld [hli], a
	ld a, 148 + 8
	ld [hli], a
	ld a, 3
	ld [hli], a
	ld [hl], 1
	pop hl
	ret

TC_Brackets:
	; Flip one three-tile corner around the current row.
	ld hl, wShadowOAM
	ld a, [wTC_Selection]
	swap a
	add (TC_LIST_Y - 1) * 8 + 16
	ld b, a
	ld c, 0
	call .half
	ld a, b
	add 14
	ld b, a
	ld c, OAM_YFLIP
.half
	lb de, 55 + 8, 8
	call .edge
	set B_OAM_XFLIP, c
	lb de, 136 + 8, -8
.edge
for tile_id, 3
	ld a, b
	ld [hli], a
	ld a, d
	ld [hli], a
	add e
	ld d, a
	ld a, tile_id
	ld [hli], a
	ld a, c
	ld [hli], a
endr
	ret

TC_PickGender:
	ld de, wTC_Wanted
	call TC_SpeciesForm
	call GetGenderRatio
	ld a, c
	and a
	jr z, .fixed
	cp GENDER_F100
	jr nc, .fixed
	call ClearSprites
	call TC_ClearDetails
	hlcoord 8, 8
	ld de, .Options
	rst PlaceString
	xor a
	ld [wTC_Help], a
	ld a, 3
	ld bc, 2 * SCREEN_WIDTH
	hlcoord 7, 10
	farcall TC_Select
	ret z
	ld a, [wTC_Selection]
	ld [wTC_Preference], a
.fixed
	or 1
	ret
.Options:
	db "Gender?<NEXT>Either<NEXT>Male ♂<NEXT>Female ♀@"

; The server sends species as a big-endian number, whereas menu helpers
; use the species byte in c and the form (including the extra bit) in b.
TC_SpeciesForm:
	ld a, [de]
	and 1
	swap a
	add a
	or PLAIN_FORM
	ld b, a
	inc de
	ld a, [de]
	ld c, a
	ret

TC_PrintListingName::
	; de = species and gender, hl = the gender tile before its name.
	call TC_SpeciesForm
	inc de
	ld a, [de]
	call TC_Sex
	inc hl
	jmp TC_PrintSpecies

TC_Sex:
	; Nidoran already includes its gender symbol in the species name.
	bit MON_EXTSPECIES_F, b
	jr nz, .show
	ld d, a
	ld a, c
	cp NIDORAN_F
	ret z
	cp NIDORAN_M
	ret z
	ld a, d
.show
	dec a
	jr z, .male
	dec a
	ret nz
	ld [hl], '♀'
	ret
.male
	ld [hl], '♂'
	ret

TC_Searching::
	; Hide the previous offer's minis before replacing them in VRAM.
	call ClearSprites
	call TC_TradeFrame
	call TC_SearchTitle
	call TC_FilterMini
	ld de, wTC_Wanted
	call TC_PrintRequest
	ld de, .Searching
	jr TC_SearchMessage
.Searching:
	db "Searching…@"

TC_NoOffers::
	ld de, .Empty
	jr TC_SearchMessage
.Empty:
	db "No offers.@"

TC_SearchMessage:
	push de
	call TC_ClearDetails
	pop de
	hlcoord 7, 11
	rst PlaceString
	jmp TC_Present

TC_DrawRequest:
; de points to a species followed by a gender preference.
	ld a, [de]
	ld b, a
	inc de
	ld a, [de]
	dec de
	or b
	jr z, .surprise
	call TC_PrintRequest
	xor a
	ld de, vTiles2 tile TC_WANT_TILE
	ld hl, wBGPals1 palette TC_WANT_PAL + 2
	call TC_Mini
	jmp TC_WantMini
.surprise
	hlcoord 8, 4
	ld de, .Surprise
	rst PlaceString
	ld de, vTiles2 tile TC_WANT_TILE
	call TC_Question
	jmp TC_WantMini
.Surprise:
	db "Surprise!@"

TC_PrintRequest:
	call TC_SpeciesForm
	push bc
	inc de
	ld a, [de]
	hlcoord 6, 4
	call TC_Sex
	hlcoord 8, 4
	call TC_PrintSpecies
	pop bc
	ret

TC_DrawCard:
	; A listing describes the other player's offer. Put it in terms
	; of what the local player will get and give.
	ld a, [wTC_Status]
	and a
	jr z, .listing
	call TC_LoadHaveWant
	ld de, .Sent
	jr .standard
.listing
	; Browse can switch directly from card to card. Load the next pair
	; into the two slots that aren't on screen until the text is ready.
	; Search always shows its filter between cards, preserving both icons.
	hlcoord 1, 13
	ld a, [hl]
	push af
	call TC_ResetFrame
	hlcoord 1, 4
	ld de, .Give
	rst PlaceString
	ld de, .Get
	pop af
	cp TC_HAVE_TILE
	jr nz, .standard
	call .names
	xor a
	ld de, vTiles2 tile TC_QUESTION_TILE
	ld hl, wBGPals1 palette TC_QUESTION_PAL + 2
	call TC_Mini
	call TC_QuestionMini
	ld de, wTC_Ask
	call TC_PrintRequest
	call TC_DrawFilterMini
	jmp TC_ClearDetails
.standard
	call .names
	xor a
	ld de, vTiles2 tile TC_HAVE_TILE
	ld hl, wBGPals1 palette TC_HAVE_PAL + 2
	call TC_Mini
	call TC_HaveMini
	ld de, wTC_Ask
	call TC_DrawRequest
	jmp TC_ClearDetails
.names
	hlcoord 1, 2
	rst PlaceString
	ld de, wTC_Species
	call TC_SpeciesForm
	hlcoord 6, 2
	ld a, [wTC_Gender]
	call TC_Sex
	push bc
	hlcoord 8, 2
	call TC_PrintSpecies
	pop bc
	ret
.Get:
	db "Get@"
.Give:
	db "Give@"
.Sent:
	db "Sent@"

TC_ViewCard::
	call TC_DrawCard
	; A listing has status zero. The three receipt states follow it.
	ld a, [wTC_Status]
	ld hl, .Headings
	call GetNthString
	ld d, h
	ld e, l
	hlcoord 7, 7
	rst PlaceString
	ld a, [wTC_Status]
	ld hl, PO_LobbyGFX + PO_TILE_CORNER * TILE_SIZE
	ld bc, 4 tiles
	rst AddNTimes
	ld d, h
	ld e, l
	ld hl, vTiles2 tile TC_BADGE_TILE
	lb bc, BANK(PO_LobbyGFX), 4
	call Get2bpp
	hlcoord 8, 9
	ld a, TC_BADGE_TILE
	ld d, 2
	call TC_PlaceMini
	hlcoord 12, 9
	ld de, wTC_Level
	farcall TC_Level
	ld a, [wTC_Status]
	and a
	hlcoord 8, 11
	ld de, .Browse
	jr z, .help
	hlcoord 8, 12
	ld de, .Collect
	cp TC_WAITING
	jr nz, .help
	ld de, .Withdraw
.help
	rst PlaceString
	call TC_Present
.wait
	farcall PO_LobbyInput
	bit B_PAD_B, a
	jr nz, .cancel
	bit B_PAD_A, a
	jr nz, .select
	bit B_PAD_RIGHT, a
	jr z, .wait
	ld a, [wTC_Status]
	and a
	jr nz, .wait
	ld a, PAD_RIGHT
	and a
	ret
.select
	ld a, PAD_A
	and a
	ret
.cancel
	xor a
	ret
.Headings:
	db " GTS offer@"
	db " Waiting…@"
	db "Trade ready@"
	db "Offer ended@"
.Browse:
	db "Right:Next<NEXT>A:Trade<NEXT>B:Back@"
.Withdraw:
	db "A:Withdraw<NEXT>B:Leave@"
.Collect:
	db "A:Collect<NEXT>B:Leave@"

TC_ReviewOffer::
	call TC_LoadHaveWant
	call TC_DrawHave
	ld a, [wTC_Action]
	cp TC_SEARCH
	ld de, wTC_Wanted
	jr nz, .request
	ld de, wTC_Species ; the listing's actual gender, even for Either
.request
	call TC_DrawRequest
	call TC_ClearDetails
	ld a, [wTC_Slot]
	ld bc, MON_NAME_LENGTH
	ld hl, wPartyMonNicknames
	rst AddNTimes
	ld d, h
	ld e, l
	hlcoord 8, 7
	rst PlaceString
	ld a, [wTC_Action]
	cp TC_SEARCH
	ld de, .Deposit
	jr nz, TC_Ask
	ld de, .Trade
	jr TC_Ask
.Deposit:
	db "Save and<NEXT>deposit?@"
.Trade:
	db "Save and<NEXT>trade?@"

TC_ReviewWithdrawal::
	call TC_DrawCard
	ld de, .Ask
	jr TC_Ask
.Ask:
	db "Withdraw<NEXT>deposit?@"

TC_Ask:
	hlcoord 8, 9
	rst PlaceString
	hlcoord 9, 13
	ld de, .Options
	rst PlaceString
	farcall ApplyPals
	xor a
	ld [wTC_Help], a
	ld a, 2
	ld bc, 2 * SCREEN_WIDTH
	hlcoord 8, 13
	farcall TC_Select
	ret z
	ld a, [wTC_Selection]
	and a
	ret
.Options:
	db "No<NEXT>Yes@"

TC_HaveWantGFX:
INCBIN "gfx/mobile/havewant.2bpp"
.end
	assert .end - TC_HaveWantGFX <= TC_HAVE_TILE * TILE_SIZE

TC_HaveWantTilemap:
INCBIN "gfx/mobile/havewant.tilemap"
	assert @ - TC_HaveWantTilemap == SCREEN_AREA

TC_SelectGFX:
INCBIN "gfx/mobile/havewant_select.2bpp"
	assert @ - TC_SelectGFX == 5 tiles

TC_HaveWantPals:
INCLUDE "gfx/mobile/havewant.pal"
	assert @ - TC_HaveWantPals == (TC_NUM_BG_PALS + 3) palettes
POPS
