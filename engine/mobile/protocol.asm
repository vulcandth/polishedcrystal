; One request at a time. Carry means a signal in b or a lost connection.
DEF PO_PROFILE_0 EQU 4 + NAME_LENGTH + PARTYMON_STRUCT_LENGTH * 4
DEF PO_PROFILE_1 EQU 2 * PARTYMON_STRUCT_LENGTH + PARTY_LENGTH * (NAME_LENGTH + MON_NAME_LENGTH)
DEF PO_PROFILE_2 EQU MAIL_STRUCT_LENGTH * (PARTY_LENGTH - 1)
DEF PO_PROFILE_3 EQU MAIL_STRUCT_LENGTH
assert wPartyMon5 - wPartyMons == PARTYMON_STRUCT_LENGTH * 4
assert wPartyMonNicknamesEnd - wPartyMon5 == PO_PROFILE_1
assert wOTPartyDataEnd - wOTPartyMon5 == PO_PROFILE_1
assert wMobileLinkReceivedMailEnd - wMobileLinkReceivedMail == PO_PROFILE_2 + PO_PROFILE_3
assert PO_PROFILE_CHUNKS == 4

PO_Disconnect:
	xor a ; PO_CMD_DISCONNECT
	ld [wPO_Command], a
	; DISCONNECT has no reply. Don't block on a length byte.
	ld hl, wPO_Data
	ld b, 1
	call ExchangeTCPData
	ret c
	ld a, [wMobileConnectionID]
	ld [wMobilePacketContent], a
	ld b, 1
	ld a, MOBILE_COMMAND_CLOSE_TCP_CONNECTION
	jmp SendAndWait

PO_GetStatus:
	ld a, PO_CMD_STATUS
	lb bc, 1, 2
	call PO_ExchangeFixed
	ret c
	ld a, [wPO_Content]
	ld [wPO_UserID], a
	and a ; zero is closed or full
	ret

PO_UploadProfile:
	; DoBattle recalculates the local party, including EV caps and hyper
	; training. Share those same stats so both consoles resolve damage
	; and speed ties against exactly the same values.
	farcall FixPlayerEVsAndStats
	; Every chunk requires an acknowledgement before sending the next.
	xor a
	ld [wPO_Content], a
	ld hl, wPlayerID
	ld de, wPO_Content + 1
	ld bc, 2
	rst CopyBytes
	ld a, [wPartyCount]
	ld [de], a
	inc de
	ld a, [wPlayerGender]
	ld [de], a
	inc de
	ld hl, wPlayerName
	ld c, NAME_LENGTH
	rst CopyBytes
	ld hl, wPartyMons
	ld c, wPartyMon5 - wPartyMons
	rst CopyBytes
	ld a, PO_CMD_SETINFO
	lb bc, PO_PROFILE_0 + 2, 1
	call PO_ExchangeFixed
	ret c

	ld a, 1
	ld [wPO_Content], a
	ld hl, wPartyMon5
	ld de, wPO_Content + 1
	ld bc, PO_PROFILE_1
	rst CopyBytes
	ld a, PO_CMD_SETINFO
	lb bc, PO_PROFILE_1 + 2, 1
	call PO_ExchangeFixed
	ret c

	ld a, 2
	ld hl, sPartyMail
	ld bc, PO_PROFILE_2
	call .SendMail
	ret c
	ld a, 3
	ld hl, sPartyMail + PO_PROFILE_2
	ld bc, PO_PROFILE_3
	call .SendMail
	ret c
	ld a, 1
	ld [wPO_GuestReady], a
	ret
.SendMail:
	ld [wPO_Content], a
	push bc
	ld a, BANK(sPartyMail)
	call GetSRAMBank
	ld de, wPO_Content + 1
	rst CopyBytes
	call CloseSRAM
	pop bc
	ld b, c
	inc b
	inc b
	ld c, 1
	ld a, PO_CMD_SETINFO
	jmp PO_ExchangeFixed

PO_DownloadProfile:
	; Validate each response before any of it reaches the link party.
	call PO_GetTrainer
	ret c
	ld hl, wPO_Content
	ld de, wOTPlayerID
	ld bc, 2
	rst CopyBytes
	ld a, [hli]
	dec a
	cp PARTY_LENGTH
	jmp nc, PO_BadInfo
	inc a
	ld [wOTPartyCount], a
	ld a, [hli]
	cp PLAYER_BETA + 1
	jmp nc, PO_BadInfo
	ld [wOTPlayerGender], a
	ld de, wOTPlayerName
	ld c, NAME_LENGTH
	rst CopyBytes
	ld de, wOTPartyMons
	ld c, wOTPartyMon5 - wOTPartyMons
	rst CopyBytes

	lb bc, 1, PO_PROFILE_1
	ld de, wOTPartyMon5
	ld a, BANK(wOTPartyMon5)
	call PO_ReceiveChunk
	ret c
	call PO_CheckParty
	ret c
	call PO_SanitizeNames
	lb bc, 2, PO_PROFILE_2
	ld de, wMobileLinkReceivedMail
	ld a, BANK(wMobileLinkReceivedMail)
	call PO_ReceiveChunk
	ret c
	lb bc, 3, PO_PROFILE_3
	ld de, wMobileLinkReceivedMail + PO_PROFILE_2
	ld a, BANK(wMobileLinkReceivedMail)
	call PO_ReceiveChunk
	ret c
	call PO_GetInfoVersion
	ret c
	ld [wPO_LastGetInfoVersion], a
	ret

PO_GetInfoVersion:
	ld a, [wPO_SelectedID]
	ld [wPO_Content], a
	ld a, PO_CMD_GETINFO_VER
	lb bc, 2, 2
	call PO_ExchangeFixed
	ret c
	ld a, [wPO_Content]
	ret

PO_ListUsers:
	ld a, [wPO_RosterCommand]
	cp PO_CMD_LISTUSERS
	jr z, .legacy
	cp PO_CMD_LISTPAGE
	jr z, .request
	; LISTFIRST has no arguments. An older server can safely reject
	; this one byte without interpreting a cursor as another command.
	ld a, [wPO_Mode]
	cp PO_MODE_LEGACY
	jr z, .fallback
	ld a, PO_CMD_LISTFIRST
	ld b, 1
	call PO_ExchangeData
	jr nc, .page
	ld a, b
	cp PO_SIGNAL_ERROR
	jr nz, .error
	ld a, [wPO_Content]
	cp PO_ERROR_UNKNCMD
	jr z, .fallback
.error
	scf
	ret
.fallback
	ld a, PO_CMD_LISTUSERS
	ld [wPO_RosterCommand], a
.legacy
	ld a, PO_CMD_LISTUSERS
	ld b, 1
	call PO_ExchangeData
	ret c
	ld a, [wPO_UserCount]
	cp PO_LEGACY_USERS + 1
	jmp nc, PO_Disconnected
	ld hl, 2
	ld bc, PO_USER_SIZE
	call AddNTimes
	ld a, [wPO_ResponseSize]
	cp l
	ret z
	jmp PO_Disconnected

.request
	; Zero anchor = explicit move. Otherwise follow this Trainer across
	; changes to the roster, even if the selection moves to another page.
	ld a, [wPO_Cursor]
	ld [wPO_Content], a
	ld a, [wPO_SelectedID]
	ld [wPO_Content + 1], a
	ld a, PO_CMD_LISTPAGE
	ld b, 3
	call PO_ExchangeData
	ret c
.page
	ld a, PO_CMD_LISTPAGE
	ld [wPO_RosterCommand], a
	; Validate the header, absolute cursor and exact number of cards
	; before indexing the shared receive buffer.
	ld a, [wPO_ResponseSize]
	cp 4
	jr c, .bad
	ld a, [wPO_PageTotal]
	cp PO_MAX_USERS
	jr nc, .bad
	ld b, a
	ld a, [wPO_PageCursor]
	and a
	jr z, .first
	cp b
	jr nc, .bad
	and -PO_PAGE_SIZE
.first
	ld c, a
	ld a, b
	sub c
	cp PO_PAGE_SIZE
	jr c, .count
	ld a, PO_PAGE_SIZE
.count
	ld hl, 4
	ld bc, PO_USER_SIZE
	call AddNTimes
	ld a, [wPO_ResponseSize]
	cp l
	ret z
.bad
	jmp PO_Disconnected

PO_PollTurn:
	ld a, [wLinkMode]
	cp LINK_MOBILE_TRADE
	jr nz, .battle
	ld a, [wPlayerLinkAction]
	ld [wPO_Content], a
	ld a, PO_CMD_TRADETURN
	lb bc, 2, 2
	call PO_ExchangeFixed
	ret c
	ld a, [wPO_Content]
	ld [wOtherPlayerLinkAction], a
	cp $ff
	ret z
	or 1
	ret

.battle
	ld a, [wPO_RNGPointer]
	swap a
	ld b, a
	ld a, [wLinkBattleSentAction]
	and $f
	or b
	ld [wPO_BattleCommand], a
	ld a, PO_CMD_BATTLETURN
	ld b, 2
	call PO_ExchangeData
	ret c
	ld a, [wPO_ResponseSize]
	cp 2
	jr nz, .turn
	ld a, [wPO_BattleCommand]
	cp $ff
	ret z ; waiting for the other player
	jmp PO_Disconnected
.turn
	cp 2 + PO_RNG_LENGTH
	jmp nz, PO_Disconnected
	; A party summary can overwrite the packet between turns.
	ld hl, wPO_TurnRNG
	ld de, wPO_RNGStream
	ld bc, PO_RNG_LENGTH
	rst CopyBytes
	xor a
	ld [wPO_RNGPointer], a
	ld a, [wPO_BattleCommand]
	ld b, a
	ldh a, [hSerialConnectionStatus]
	cp USING_EXTERNAL_CLOCK
	jr z, .host
	swap b
.host
	ld a, b
	and $f
	ld [wOtherPlayerLinkAction], a
	or 1
	ret

PO_Invite:
	ld a, [wPO_SelectedID]
	ld [wPO_Content], a
	ld a, [wPO_Activity]
	jr PO_Pair

PO_SetReply:
	ld a, b
	ld [wPO_Content], a
	ld a, PO_CMD_SETREPLY
PO_Pair:
	; Either a pending reply [0] or the two participant IDs.
	ld b, 2
	call PO_ExchangeData
	ret c
	ld a, [wPO_ResponseSize]
	cp 2
	jr nz, .paired
	ld a, [wPO_Content]
	and a
	ret z
	jmp PO_Disconnected
.paired
	cp 3
	jmp nz, PO_Disconnected
	ld a, [wPO_UserID]
	ld hl, wPO_Content
	cp [hl]
	jr z, .first
	inc hl
	cp [hl]
	jmp nz, PO_Disconnected
	dec hl
	jr .check_peer
.first
	inc hl
.check_peer
	ld a, [wPO_SelectedID]
	and a
	jmp z, PO_Disconnected
	cp [hl]
	jmp nz, PO_Disconnected
	or 1
	ret

PO_BadInfo:
	ld a, PO_ERROR_BADINFO
PO_ProfileError:
	ld [wPO_Content], a
	ld b, PO_SIGNAL_ERROR
	scf
	ret

PO_CheckParty:
; The battle engine searches for a usable lead. Don't let it search
; outside the party, or let a trade display an invalid level or species.
	ld a, [wOTPartyCount]
	ld b, a
	ld c, 0
	ld hl, wOTPartyMons
.loop
	ld a, [hl]
	and a
	jr z, PO_BadInfo
	ld de, MON_FORM
	add hl, de
	bit MON_EXTSPECIES_F, [hl]
	jr z, .normal
	cp LOW(NUM_SPECIES) + 1
	jr nc, PO_BadInfo
	jr .level
.normal
	cp EGG
	jr nc, PO_BadInfo
.level
	ld de, MON_LEVEL - MON_FORM
	add hl, de
	ld a, [hl]
	dec a
	cp MAX_LEVEL
	jr nc, PO_BadInfo
	ld de, MON_HP - MON_LEVEL
	add hl, de
	ld a, [hli]
	or [hl]
	or c
	ld c, a
	ld de, PARTYMON_STRUCT_LENGTH - MON_HP - 1
	add hl, de
	dec b
	jr nz, .loop
	ld a, [wPO_Activity]
	cp PO_CMD_TRADEUSER
	ret z
	ld a, c
	and a
	jr z, .no_lead
	; Check both teams before either console starts the battle.
	farcall CheckPlayerPartyForFitPkmn
	ld a, d
	and a
	ret nz
.no_lead
	ld a, PO_ERROR_NO_LEAD
	jr PO_ProfileError

PO_GetTrainer:
; The first chunk contains the selected Trainer's name and ID.
	lb bc, 0, PO_PROFILE_0
	jr PO_RequestChunk

PO_ReceiveChunk:
; b = chunk, c = exact size, a:de = WRAM destination
	push af
	push bc
	push de
	call PO_RequestChunk
	pop de
	jr c, .error
	pop bc
	pop af
	ld b, 0
	ld hl, wPO_Content
	call FarCopyWRAM
	and a
	ret
.error
	pop hl
	pop hl
	ret

PO_RequestChunk:
	ld a, [wPO_SelectedID]
	ld [wPO_Content], a
	ld a, b
	ld [wPO_Content + 1], a
	ld a, PO_CMD_GETINFO
	ld b, 3
	inc c
	; fallthrough

PO_ExchangeFixed:
; a = command, b = request size, c = expected reply size including echo
	push bc
	call PO_ExchangeData
	pop de
	ret c
	ld a, [wPO_ResponseSize]
	cp e
	ret z
	jr PO_Disconnected

PO_ExchangeData:
; An adapter transaction can contain no bytes, just the length, part of
; the response, or all of it. Consume each TCP byte exactly once. The
; length prefix itself never enters wPO_Data, even for a full roster.
	ld [wPO_Command], a
	push af
	; The first TCP reply can lag behind the adapter's successful OPEN,
	; especially during fast-forward. SECURE can also wait for a
	; durable database commit. Poll longer without resending a request.
	cp PO_CMD_STATUS
	jr z, .slow
	cp PO_CMD_SECURE
	ld a, 8
	jr nz, .ready
.slow
	ld a, 20
.ready
	ld [wPO_EmptyPolls], a
	ld hl, wPO_Data
	call ExchangeTCPData
	ld de, wPO_Data
	ld c, 0 ; remaining payload bytes, 0 while awaiting the length
.packet
	jr c, .failed
	ld a, [wMobilePacketSize]
	and a
	jr z, .failed
	dec a ; skip the adapter's socket ID
	jr z, .empty
	ld b, a
	ld hl, wMobilePacketContent + 1
	ld a, c
	and a
	jr nz, .copy
	ld a, [hli]
	and a
	jr z, .failed
	ld [wPO_ResponseSize], a
	ld c, a
	dec b
	jr z, .poll
.copy
	ld a, c
	sub b
	jr c, .failed
	push af
	ld c, b
	ld b, 0
	rst CopyBytes
	pop af
	ld c, a
	jr z, .complete
	jr .poll
.empty
	ld hl, wPO_EmptyPolls
	dec [hl]
	jr z, .failed
.poll
	push bc
	push de
	call PollTCPData
	pop de
	pop bc
	jr .packet
.complete
	ld a, [wPO_Command]
	ld b, a
	pop af
	cp b
	ret z
	ld a, [wPO_ResponseSize]
	cp 2
	jr nz, PO_Disconnected
	ld a, b
	cp PO_SIGNAL_ERROR
	jr z, .signal
	cp PO_SIGNAL_ASKBATTLE
	jr z, .signal
	cp PO_SIGNAL_ASKTRADE
	jr nz, PO_Disconnected
.signal
	scf
	ret
.failed
	pop af
PO_Disconnected:
	ld b, PO_CMD_DISCONNECT
	scf
	ret

PO_ExchangeTurn:
; Wait for a battle or trade partner, with a bounded number of polls.
	ld c, 120
.poll
	push bc
	xor a
	ldh [hJoypadSum], a
	call PO_PollTurn
	jr c, .error
	pop bc
	ret nz
	push bc
	ld c, 60
	call DelayFrames
	pop bc
	ld a, [wPO_TradeOffering]
	and a
	jr z, .tick
	ldh a, [hJoypadSum]
	bit B_PAD_B, a
	jmp nz, PO_CloseTrade
.tick
	dec c
	jr nz, .poll
	ld a, PO_ERROR_TIMEOUT
	jr PO_SetLinkError
.error
	pop hl
PO_RecordLinkError:
	ld a, b
	and a
	ld a, PO_ERROR_OFFLINE
	jr z, PO_SetLinkError
	ld a, [wPO_Content]
PO_SetLinkError:
	ld [wPO_LinkError], a
	scf
	ret

PO_SanitizeNames:
; Names are fixed-width fields, never scripts. Preserve the three extra
; bytes after each OT name (including hyper training) verbatim.
	ld hl, wOTPlayerName
	ld c, PLAYER_NAME_LENGTH - 1
	call PO_TerminateName
	ld hl, wOTPartyMonOTs
	ld c, PLAYER_NAME_LENGTH - 1
	call .party
	ld hl, wOTPartyMonNicknames
	ld c, MON_NAME_LENGTH - 1
.party
	ld b, PARTY_LENGTH
.loop
	push hl
	push bc
	call PO_TerminateName
	pop bc
	pop hl
	ld de, NAME_LENGTH
	add hl, de
	dec b
	jr nz, .loop
	ret

PO_TerminateName:
	ld a, [hl]
	cp FIRST_REGULAR_TEXT_CHAR
	jr c, .end
	inc hl
	dec c
	jr nz, PO_TerminateName
.end
	ld [hl], '@'
	ret
