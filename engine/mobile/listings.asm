; A GTS page lives in the authenticated reply buffer until another request.
; Viewing a card, choosing a party member and declining the confirmation all
; leave that page intact. Only the selected ticket can authorize a trade.
TC_BrowseListings:
	ld a, TC_SEARCH ; share the exact-offer checks and immediate delivery
	ld [wTC_Action], a
	ld de, .Loading
	call TC_Wait
	ld hl, 1
.fetch
	call TC_FetchPage
	ret c
.draw
	call TC_DrawListings
	call PO_ResetInput
.wait
	call PO_LobbyInput
	bit B_PAD_B, a
	jr nz, .cancel
	bit B_PAD_START, a
	jr nz, .refresh
	ld b, a
	ld hl, wTC_RowCount
	ld a, [hl]
	and a
	ld a, b
	jr z, .empty
	bit B_PAD_A, a
	jr nz, .view
	bit B_PAD_RIGHT, a
	jr nz, .right
	bit B_PAD_LEFT, a
	jr nz, .left
	bit B_PAD_DOWN, a
	jr nz, .down
	bit B_PAD_UP, a
	jr z, .wait
	ld a, [wTC_BrowseRow]
	and a
	jr nz, .up
	ld a, [hl]
.up
	dec a
	jr .cursor
.down
	ld a, [wTC_BrowseRow]
	inc a
	cp [hl]
	jr c, .cursor
	xor a
.cursor
	ld [wTC_BrowseRow], a
	jr .draw
.cancel
	xor a
	ret
.empty
	bit B_PAD_A, a
	jr z, .wait
.refresh
	call TC_CurrentPage
	jr .fetch
.right
	call TC_NextPage
	jr .fetch
.left
	call TC_CurrentPage
	dec hl
	ld a, h
	or l
	call z, TC_LastPage
	jr .fetch

.view
	; Keep the card graphics loaded while moving from offer to offer.
	farcall TC_LoadHaveWant
.card
	ld a, [wTC_BrowseRow]
	call TC_ListingAt
	call TC_CopyListing
	farcall TC_ViewCard
	bit B_PAD_RIGHT, a
	jr nz, .next
	call TC_RestoreDesk
	and a
	jr z, .draw
	; The ticket fixes the exact offer. The query needs the offered
	; species and Either, even when the offered Pokémon is genderless.
	ld hl, wTC_Species
	ld de, wTC_Wanted
	ld bc, 2
	rst CopyBytes
	call TC_ConsiderListing
	jmp z, .draw
	ret
.next
	ld hl, wTC_BrowseRow
	inc [hl]
	ld a, [wTC_RowCount]
	cp [hl]
	jr nz, .card
	call TC_NextPage
	call TC_FetchPage
	jr c, .restore
	jr nz, .card
.restore
	call TC_RestoreDesk
	ret c
	jmp .draw
.Loading:
	db "Loading offers…@"

TC_NextPage:
	call TC_CurrentPage
	ld a, [wTC_Pages]
	cp h
	jr nz, .next
	ld a, [wTC_Pages + 1]
	cp l
	jr nz, .next
	ld hl, 1
	ret
.next
	inc hl
	ret

TC_CurrentPage:
	ld hl, wTC_Page
	jr TC_ReadPage
TC_LastPage:
	ld hl, wTC_Pages
TC_ReadPage:
	ld a, [hli]
	ld l, [hl]
	ld h, a
	ret

TC_ListingAt:
	ld hl, wTC_Listings
	ld bc, TC_LISTING_SIZE
	rst AddNTimes
	ret

TC_FetchPage:
	ld a, h
	ld [wTC_Body], a
	ld a, l
	ld [wTC_Body + 1], a
	ld a, TC_BROWSE_GTS
	lb bc, 2, wTC_PageEnd - wTC_Page
	call TC_Exchange
	ret c
	call TC_CurrentPage
	ld a, h
	or l
	jr z, .bad
	ld d, h
	ld e, l
	call TC_LastPage
	ld a, l
	sub e
	ld a, h
	sbc d
	jr c, .bad
	xor a
	ld [wTC_BrowseRow], a
	ld a, [wTC_RowCount]
	cp TC_PAGE_SIZE + 1
	jr nc, .bad
	and a
	ret z
	ld c, a
	ld hl, wTC_Listings
.check
	call TC_CheckListing
	ret c
	dec c
	jr nz, .check
	or 1 ; nonempty
	ret
.bad
	jmp TC_BadReply

TC_CheckListing:
	; Check bounds before using either species as a name or icon index.
	; A blank ticket would turn an acceptance into an untargeted deposit.
	xor a
	ld b, 8
.ticket
	or [hl]
	inc hl
	dec b
	jr nz, .ticket
	and a
	jr z, .bad
	call .species
	ret c
	ld a, [hli]
	dec a
	cp 3 ; offered gender
	jr nc, .bad
	ld a, [hli]
	dec a
	cp MAX_LEVEL
	jr nc, .bad
	call .species
	ret c
	ld a, [hli]
	cp 3 ; either, male, female
	jr nc, .bad
	and a
	ret
.species
	ld a, [hli]
	and a
	jr z, .normal
	dec a
	jr nz, .bad
	ld a, [hli]
	dec a
	cp LOW(NUM_SPECIES)
	jr .range
.normal
	ld a, [hli]
	dec a
	cp EGG - 1
.range
	jr nc, .bad
	and a
	ret
.bad
	jmp TC_BadReply

TC_DrawListings:
	ld de, .Title
	call PO_DrawTitledFrame
	ld a, [wTC_RowCount]
	and a
	jmp z, .empty
	dec a
	jr z, .single
	hlcoord 0, 2
	lb bc, 3 * TC_PAGE_SIZE - 1, SCREEN_WIDTH - 2
	call PO_MenuBox
	hlcoord 2, 3
	; Center shorter pages within the panel.
	ld a, [wTC_RowCount]
	cpl
	add TC_PAGE_SIZE + 1
	ld bc, SCREEN_WIDTH
	rst AddNTimes
	jr .rows
.single
	call PO_DrawPhone
	hlcoord 0, 9
	lb bc, 4, SCREEN_WIDTH - 2
	call PO_MenuBox
	hlcoord 2, 11
.rows
	push hl
	ld b, 0
.row
	push bc
	push hl
	ld a, b
	call TC_DrawListingRow
	pop hl
	ld bc, 3 * SCREEN_WIDTH
	add hl, bc
	pop bc
	inc b
	ld a, [wTC_RowCount]
	cp b
	jr nz, .row
	pop hl
	dec hl
	ld a, [wTC_BrowseRow]
	ld bc, 3 * SCREEN_WIDTH
	rst AddNTimes
	ld [hl], '▶'
	ld de, wAttrmap - wTilemap + 1
	add hl, de
	call PO_LabelRow
	hlcoord 1, 14
	ld a, [wTC_Pages]
	and a
	jr nz, .pages
	ld a, [wTC_Pages + 1]
	dec a
	jr nz, .pages
	ld de, .Refresh
	rst PlaceString
	jr .controls
.pages
	ld de, .Page
	rst PlaceString
	hlcoord 7, 14
	ld de, wTC_Page
	lb bc, PRINTNUM_LEFTALIGN | 2, 5
	call PrintNum
	ld a, '/'
	ld [hli], a
	ld de, wTC_Pages
	call PrintNum
	ld [hl], '▶'
.controls
	hlcoord 0, 15
	lb bc, 1, SCREEN_WIDTH - 2
	call Textbox
	hlcoord 1, 16
	ld de, .Controls
	rst PlaceString
	jmp PO_Present
.empty
	call PO_DrawPhone
	ld de, .NoOffers
	jmp PO_Message
.Title:
	db "GTS Browse@"
.Page:
	db "Page ◀@"
.Refresh:
	db "Start:Refresh@"
.Controls:
	db "A:View      B:Back@"
.NoOffers:
	db "No open offers.<NEXT>A:Refresh   B:Back@"

TC_DrawListingRow:
	; a = row, hl = its first gender tile. Leave room for ten-letter
	; names, the offered level and the requested gender on every row.
	push hl
	call TC_ListingAt
	ld de, 8
	add hl, de
	ld d, h
	ld e, l
	pop hl
	push hl
	push de
	farcall TC_PrintListingName
	pop de
	pop hl
	push hl
	inc de
	inc de
	inc de
	push de
	ld bc, 12
	add hl, bc
	call TC_Level
	pop de
	inc de
	pop hl
	ld bc, SCREEN_WIDTH + 1
	add hl, bc
	push hl
	push de
	ld de, .Give
	rst PlaceString
	pop de
	pop hl
	ld bc, 5
	add hl, bc
	farjp TC_PrintListingName
.Give:
	db "Give@"
