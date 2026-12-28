; Trade Corner. All sensitive requests use the same authenticated framing
; on emulators and physical adapters. Only a probe and a challenge are public.
DEF TC_IDLE EQU 0
DEF TC_DEPOSITED EQU 1
DEF TC_RECEIVED EQU 2
DEF TC_WAITING EQU 1
DEF TC_MATCHED EQU 2
DEF TC_RETURNED EQU 3
DEF TC_WONDER EQU 0
DEF TC_GTS EQU 1
DEF TC_SEARCH EQU 2
DEF TC_BROWSE EQU 3
DEF TC_RESUME EQU 4
DEF TC_MON_SIZE EQU PARTYMON_STRUCT_LENGTH + MON_NAME_LENGTH + NAME_LENGTH
assert TC_MON_SIZE == 70
assert wTempMonOT + NAME_LENGTH - wTempMon == TC_MON_SIZE

TC_Who:
	ld a, PO_CMD_CORNER
	lb bc, 1, 17
	jmp PO_ExchangeFixed

TC_Visit:
	; Stay hidden from live players. Never send SETINFO or fall back to
	; the public roster when the server does not offer Trade Corner.
	call PO_EnterMenu
	call nc, TC_Who
	jr nc, .available
	ld a, b
	and a
	scf
	ret z
	ld de, .Unavailable
	jmp TC_Notice
.Unavailable:
	db "Trade Corner is<NEXT>unavailable.@"
.available
	call TC_Connect
	push af
	ld a, [wPO_Content] ; keep only the error code across the wipe
	push af
	push bc
	call TC_ClearKeys
	pop bc
	pop de
	pop af
	ret nc
	ld a, b
	and a
	scf
	ret z
	ld a, d
	cp PO_ERROR_UNAUTHORIZED
	ld de, .Failed
	jmp z, TC_Notice
	cp PO_ERROR_BAD_RECORD
	ld de, .BadReply
	jmp z, TC_Notice
	cp $10
	jr c, .common
	sub $10
	cp 6
	jr nc, .unknown
	ld hl, .Errors
	call GetNthString
	ld d, h
	ld e, l
	jmp TC_Notice
.unknown
	xor a
.common
	call PO_ShowError
	and a
	ret
.Failed:
	db "Sign-in failed.<NEXT>Check pairing.@"
.BadReply:
	db "Bad reply.<NEXT>Try again.@"
.Errors:
	db "Wrong save for<NEXT>this account.@"
	db "Receipt mismatch.<NEXT>Use latest save.@"
	db "That #mon can't<NEXT>be deposited.@"
	db "Offer changed.<NEXT>Check again.@"
	db "Make room in<NEXT>your party.@"
	db "Please try again<NEXT>later.@"

TC_ClearKeys:
	xor a
	ld [wPO_Key], a
	ld [wPO_CodeLength], a
	ld hl, wTC_Secret
	ld bc, wTC_WorkEnd - wTC_Secret
	rst ByteFill
	ld hl, wAESKeys
	ld bc, wAESWorkEnd - wAESKeys
	rst ByteFill
	ld hl, wPO_Content
	ld bc, 254
	rst ByteFill
	ret

TC_Connect:
	farcall LoadPokemonData
	ld hl, wTC_Magic
	ld a, [hli]
	cp $54
	jr nz, .new
	ld a, [hl]
	cp $43
	jr nz, .new
	; Persist a fresh login counter before sending the first record.
	; A failed connection costs one count and is safe to retry.
	ld hl, wTC_LoginCounter + 3
	ld b, 4
.increment
	inc [hl]
	jr nz, .returning
	dec hl
	dec b
	jr nz, .increment
	jr .pair
.returning
	farcall SaveAfterLinkTrade
	call TC_Challenge
	ret c
	ld hl, wTC_LoginCounter
	ld de, wTC_Counter
	ld bc, 4
	rst CopyBytes
	ld hl, wTC_DeviceKey
	farcall TC_Derive
	ld a, TC_SIGNIN
	call TC_Login
	jr nc, .check
	ld a, b
	and a
	scf
	ret z
	ld a, [wPO_Content]
	cp PO_ERROR_UNAUTHORIZED
	jr z, .pair
	scf
	ret
.new
	xor a
	ld hl, wTC_Save
	ld bc, wTC_SaveEnd - wTC_Save
	rst ByteFill
.pair
	call TC_ConfirmLink
	ret z
	call TC_EnterKey
	ret z
	call TC_Challenge
	ret c
	ld hl, wTC_Secret
	farcall TC_Derive
	ld a, TC_PAIR
	call TC_Login
	ret c
	; The setup key is now spent. Store the separate device key and
	; use it for the rest of this visit. Never save the setup key.
	ld hl, wTC_Magic
	ld a, $54
	ld [hli], a
	ld [hl], $43
	ld hl, wTC_Body + 3
	ld de, wTC_Tag
	ld bc, 8
	rst CopyBytes
	ld de, wTC_DeviceKey
	ld bc, 16
	rst CopyBytes
	xor a
	ld hl, wTC_LoginCounter
	ld bc, 4
	rst ByteFill
	farcall SaveAfterLinkTrade
	ld hl, wTC_DeviceKey
	farcall TC_Derive
.check
	call TC_Sync
	ret c
	and a
	jmp nz, TC_Pickup
	jmp TC_NewOffer

TC_Challenge:
	ld de, .Message
	call TC_Wait
	call TC_Who
	ret c
	ld hl, wPO_Content
	ld de, wTC_Challenge
	ld bc, 16
	rst CopyBytes
	xor a
	ld hl, wTC_Counter
	ld bc, 6
	rst ByteFill
	and a
	ret

.Message:
	db "Signing in…<NEXT>Please wait.@"

TC_Login:
	push af
	ld hl, wTC_Tag
	ld de, wTC_Body
	ld bc, 8
	rst CopyBytes
	ld hl, wPlayerID
	ld bc, 2
	rst CopyBytes
	ld hl, wPlayerName
	ld bc, PLAYER_NAME_LENGTH
	rst CopyBytes
	pop af
	lb bc, 18, 26
	call TC_Exchange
	ret c
	ld hl, wTC_Body + 1
	ld de, wTC_Account
	ld bc, 2
	rst CopyBytes
	and a
	ret

TC_Sync:
	; Reconcile the saved receipt. Only a ten-byte summary per slot
	; is needed. Do not upload guest mail, nicknames or unused slots.
	ld hl, wTC_Phase
	ld de, wTC_Body
	ld bc, 9
	rst CopyBytes
	ld a, [wPartyCount]
	dec a
	cp PARTY_LENGTH
	jmp nc, PO_BadInfo
	inc a
	ld [de], a
	inc de
	ld hl, wPartyMon1Species
.summary
	push af
	push hl
	ld a, [hl]
	ld [de], a
	inc de
	ld bc, MON_ID
	add hl, bc
	ld bc, 2
	rst CopyBytes
	ld bc, MON_DVS - MON_ID - 2
	add hl, bc
	ld bc, 5
	rst CopyBytes
	ld bc, MON_HP - MON_DVS - 5
	add hl, bc
	ld bc, 2
	rst CopyBytes
	pop hl
	ld bc, PARTYMON_STRUCT_LENGTH
	add hl, bc
	pop af
	dec a
	jr nz, .summary
	ld a, e
	sub LOW(wTC_Body)
	ld b, a
	ld a, TC_RECEIPT
	ld c, 8
	call TC_Exchange
	ret c
	ld hl, wTC_Body + 1
	ld de, wTC_Status
	ld bc, 8
	rst CopyBytes
	ld a, [wTC_Status]
	and a
	ret nz
	ld [wTC_Phase], a
	ret

TC_NewOffer:
	call TC_PickAction
	ret z
	ld hl, wTC_Request
	ld bc, 11
	xor a
	rst ByteFill
	ld a, [wTC_Action]
	cp TC_BROWSE
	jr z, .board
	cp TC_SEARCH
	jr z, .search
.offer
	call TC_PickParty
	jr nz, .picked
	ld a, [wTC_Action]
	and a
	ret z ; leave Online Wonder Trade
	jr TC_NewOffer
.picked
	ld a, [wTC_Action]
	and a
	jr z, .confirm
	call TC_PickSpecies
	jr z, .offer
	jr .confirm
.board
	call TC_BrowseListings
	ret c
	jr .confirmed
.search
	call TC_SearchOffers
	ret c
	jr z, TC_NewOffer
	call TC_ConsiderListing
	jr .confirmed
.confirm
	call TC_ConfirmOffer
.confirmed
	jr z, TC_NewOffer ; reconsider without reconnecting
	ld a, [wTC_Action]
	cp TC_SEARCH
	ld de, .PleaseWait
	jr nz, .stage
	ld de, .Trading
.stage
	call TC_Wait
	; Stage one full party record. Nothing can match it before the
	; cartridge saves its removal and synchronizes the new receipt.
	ld a, [wTC_Slot]
	ld [wTC_Body], a
	ld hl, wTC_Request
	ld de, wTC_Body + 1
	ld bc, 11
	rst CopyBytes
	ld a, [wTC_Slot]
	ld hl, wPartyMons
	call GetPartyLocation
	ld bc, PARTYMON_STRUCT_LENGTH
	rst CopyBytes
	ld hl, wPartyMonNicknames
	call .name
	ld hl, wPartyMonOTs
	call .name
	ld a, TC_DEPOSIT
	lb bc, 12 + TC_MON_SIZE, 8
	call TC_Exchange
	ret c
	ld hl, wTC_Body + 1
	ld de, wTC_Ticket
	ld bc, 8
	rst CopyBytes
	farcall LoadPokemonData
	ld a, [wTC_Slot]
	ld [wCurPartyMon], a
	; The slot will be gone by the time the server accepts the receipt.
	ld de, wPlayerTrademon
	call TC_BufferTrademon
	farcall RemoveMonFromParty
	ld a, TC_DEPOSITED
	call TC_SaveAndSync
	ret c
	; Accepting a specific listing gives us a delivery in this visit.
	; The saved ticket is still valid if the connection drops.
	ld a, [wTC_Action]
	cp TC_SEARCH
	jr nz, .posted
	ld a, [wTC_Status]
	cp TC_MATCHED
	jr z, .collect
	cp TC_RETURNED ; another Trainer took the offer during the save
	jmp nz, PO_BadInfo
.collect
	xor a
	jmp TC_Collect
.posted
	call MobileTradeSendAnimation
	call TC_RestoreAfterAnimation
	ld a, [wTC_Status]
	ld de, .Sent
	cp TC_WAITING
	jr z, .notice
	ld de, .Ready
.notice
	jmp TC_Notice
.name
	ld a, [wTC_Slot]
	ld bc, NAME_LENGTH
	rst AddNTimes
	ld bc, NAME_LENGTH
	rst CopyBytes
	ret
.PleaseWait:
	db "Making a deposit.<NEXT>Please wait…@"
.Trading:
	db "Making a trade.<NEXT>Please wait…@"
.Sent:
	db "Deposit saved.<NEXT>Check back later!@"
.Ready:
	db "Return here for<NEXT>your pickup!@"

TC_ConsiderListing:
	call TC_PickParty
	ret z
	jmp TC_ConfirmOffer

TC_CopyListing:
	assert TC_LISTING_SIZE == 8 + wTC_CardEnd - wTC_Card
	ld de, wTC_Target
	ld bc, 8
	rst CopyBytes
	ld de, wTC_Card
	ld bc, wTC_CardEnd - wTC_Card
	rst CopyBytes
	ret

TC_SearchOffers:
	; Keep the Have/Want tiles loaded until we leave the search.
	farcall TC_SelectWanted
	jr z, .done
.next
	farcall TC_Searching
	ld hl, wTC_Request
	ld de, wTC_Body
	ld bc, 11
	rst CopyBytes
	ld a, TC_SEARCH_GTS
	lb bc, 11, TC_LISTING_SIZE
	call TC_Exchange
	jr c, .done
	ld hl, wTC_Body + 1
	call TC_CopyListing
	ld hl, wTC_Species
	ld a, [hli]
	or [hl]
	jr z, .none
	ld hl, wTC_Body + 1
	call TC_CheckListing
	jr c, .done
	farcall TC_ViewCard
	jr z, .done
	bit B_PAD_A, a
	jr z, .next
	and a
.done
	jmp TC_RestoreDesk
.none
	farcall TC_NoOffers
	call PO_NoticeWait
	xor a
	jr .done

TC_RestoreAfterAnimation:
	; The send ends with the camera over the adapter. Blank the old
	; maps before the desk reuses the same tiles for its graphics.
	call ClearBGPalettes
	xor a
	ldh [hSCX], a
	ldh [hSCY], a
	call ClearSpriteAnims
	call ClearScreen
	call ApplyAttrmapInVBlank
	jmp PO_InitLobby

TC_BufferTrademon:
; Snapshot only the side we know. Both records come from a real party
; slot, so the animation retains the actual form, shininess and OT.
; de = wPlayerTrademon (departing) or wOTTrademon (arriving).
	ld a, MON_SPECIES
	call GetPartyParamLocationAndValue
	ld [de], a
	ld hl, wPlayerTrademonOTName - wPlayerTrademon
	add hl, de
	ld d, h
	ld e, l
	ld hl, wPartyMonOTs
	ld a, [wCurPartyMon]
	call SkipNames
	ld bc, NAME_LENGTH
	rst CopyBytes
	assert MON_PERSONALITY - MON_DVS == wPlayerTrademonPersonality - wPlayerTrademonDVs
	ld a, MON_DVS
	call GetPartyParamLocationAndValue
	ld bc, wPlayerTrademonID - wPlayerTrademonDVs
	rst CopyBytes
	ld a, MON_ID
	call GetPartyParamLocationAndValue
	ld bc, 2
	rst CopyBytes
	ret

TC_SaveAndSync:
	; Commit the party and receipt locally before acknowledging anything.
	ld [wTC_Phase], a
	farcall SaveAfterLinkTrade
	jmp TC_Sync

TC_Pickup:
	cp TC_RETURNED + 1
	jmp nc, PO_BadInfo
	; Even a recovered GTS Search has only the receiving half left.
	ld a, TC_RESUME
	ld [wTC_Action], a
.card
	call TC_ShowCard
	ret z
	ld a, [wPartyCount]
	cp PARTY_LENGTH
	jmp nc, TC_PartyFull
	ld a, [wTC_Status]
	assert TC_WAITING == 1
	dec a
	jr nz, .pickup
	call TC_ConfirmWithdraw
	jr z, .card
	ld a, 1
	jr .fetch
.pickup
	xor a
.fetch
	push af
	ld de, .Receiving
	call TC_Wait
	pop af
	jr TC_Collect
.Receiving:
	db "Picking up your<NEXT>#mon…@"

TC_Collect:
	; a = 1 to withdraw a waiting deposit, 0 to take the delivery.
	ld [wTC_Body + 8], a
	ld hl, wTC_Ticket
	ld de, wTC_Body
	ld bc, 8
	rst CopyBytes
	ld a, TC_COLLECT
	lb bc, 9, 1 + TC_MON_SIZE
	call TC_Exchange
	ret c
	ld hl, wTC_Body + 1
	ld a, [hli]
	cp TC_MATCHED
	jr z, .valid
	cp TC_RETURNED
	jmp nz, PO_BadInfo
.valid
	ld [wTC_Status], a
	ld de, wTempMon
	ld bc, TC_MON_SIZE
	rst CopyBytes
	call TC_ValidateDelivery
	ret c
	farcall LoadPokemonData
	ld a, [wPartyCount]
	ld [wCurPartyMon], a
	farcall AddTempMonToParty
	jmp c, TC_PartyFull
	ld a, [wTC_Status]
	cp TC_RETURNED
	jr nz, .trade
	; Taking back your own deposit must preserve friendship.
	ld a, MON_HAPPINESS
	call GetPartyParamLocationAndValue
	ld a, [wTempMonHappiness]
	ld [hl], a
	ld a, [wTC_Action]
	cp TC_SEARCH
	jr nz, .save
	call TC_SaveDelivery
	ret c
	ld de, .Missed
	jmp TC_Notice
.trade
	; Reveal the actual delivery before trade evolution. Until the save
	; below, a reset will fetch this same delivery with the old ticket.
	ld de, wOTTrademon
	call TC_BufferTrademon
	ld a, [wTC_Action]
	cp TC_SEARCH
	jr nz, .receive
	call MobileTradeExchangeAnimation
	jr .evolve
.receive
	call MobileTradeReceiveAnimation
.evolve
	ld a, [wPartyCount]
	dec a
	ld [wCurPartyMon], a
	; Recompute derived stats using the receiving game's rules.
	farcall UpdatePkmnStats
	ld a, LINK_MOBILE_TRADE
	ld [wLinkMode], a
	ld a, EVOLVE_TRADE
	ld [wForceEvolution], a
	farcall EvolvePokemon
	xor a
	ld [wForceEvolution], a
	ld [wLinkMode], a
	call TC_RestoreAfterAnimation
	ld de, .Saving
	call TC_Wait
.save
	call TC_SaveDelivery
	ret c
	jmp TC_Received
.Missed:
	db "Offer changed.<NEXT>#mon returned.@"
.Saving:
	db "Saving your trade.<NEXT>Please wait…@"

TC_SaveDelivery:
	ld a, TC_RECEIVED
	jmp TC_SaveAndSync

TC_PartyFull:
	ld de, .Full
	jr TC_Notice
.Full:
	db "Make room in<NEXT>your party.@"

TC_ValidateDelivery:
	ld a, [wTempMonSpecies]
	ld hl, wTempMonItem
	and a
	jmp z, PO_BadInfo
	cp EGG
	jmp nc, PO_BadInfo
	ld b, a
	ld a, [hl]
	and a
	jmp nz, PO_BadInfo
	ld hl, wTempMonForm
	bit MON_IS_EGG_F, [hl]
	jmp nz, PO_BadInfo
	bit MON_EXTSPECIES_F, [hl]
	jr z, .level
	ld a, b
	cp LOW(NUM_SPECIES) + 1
	jmp nc, PO_BadInfo
.level
	ld a, [wTempMonLevel]
	dec a
	cp MAX_LEVEL
	jmp nc, PO_BadInfo
	ld hl, wTempMonNickname
	ld c, MON_NAME_LENGTH - 1
	call PO_TerminateName
	ld hl, wTempMonOT
	ld c, PLAYER_NAME_LENGTH - 1
	call PO_TerminateName
	and a
	ret

TC_Notice:
	call TC_Wait
	call PO_NoticeWait
	and a
	ret

TC_Wait:
	push de
	call TC_Frame
	call PO_DrawPhone
	pop de
	jmp PO_Message
