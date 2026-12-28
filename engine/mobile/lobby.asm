; Lobby input and invitation lifecycle. Only a fresh A press can send an
; invitation or accept one. Directional keys can repeat while browsing.
DEF PO_REFRESH_FRAMES EQU 60
DEF PO_INVITE_SECONDS EQU 30

; Returns nz with two participant IDs, z to go back, carry on disconnect.
PO_FindByRoster:
.roster
	call PO_BrowseTrainers
	jr c, .signal
	and a
	ret z
	; The profile card stays visible while choosing an activity.
	call PO_ChooseActivity
	jr z, .roster
	ld [wPO_Activity], a
	call PO_Invite
	jr c, .signal
	ret nz
	call PO_WaitForReply
	jr nc, .reply

.signal
	ld a, b
	cp PO_CMD_DISCONNECT
	jr z, .offline
	cp PO_SIGNAL_ERROR
	jr z, .rejected
	; Invitations replace the entire roster response. Look up the
	; sender even if they joined since our last successful roster poll.
	and $7f
	ld [wPO_Activity], a
	ld a, [wPO_Content]
	ld [wPO_SelectedID], a
	call PO_GetTrainer
	jr c, .signal
	ld hl, wPO_Content + 4
	ld de, wPO_Content
	call PO_SaveTrainer
	call PO_AnswerInvite
	jr nc, .reply
	ld a, b
	cp PO_SIGNAL_ERROR
	jr nz, .signal
	ld a, [wPO_Content]
	cp PO_ERROR_REJECTED
	jr nz, .rejected
	ld a, PO_ERROR_WITHDRAWN
	call PO_ShowError
	jr .roster
.reply
	and a
	jr z, .roster
	ret

.rejected
	ld a, [wPO_Content]
	call PO_ShowError
	jr .roster

.offline
	scf
	ret

PO_BrowseTrainers:
.refresh
	call PO_BeginPoll
	call PO_ListUsers
	ret c
	call PO_EndPoll
	call PO_IndexTrainers
.redraw
	call PO_DrawRoster
.input
	call PO_LobbyInput
	bit B_PAD_B, a
	jmp nz, .leave
	bit B_PAD_A, a
	jr nz, .select
	and PAD_CTRL_PAD
	jr z, .tick
	ld c, a
	ld a, [wPO_PeerCount]
	and a
	jr z, .tick
	ld b, a
	ld a, [wPO_Cursor]
	bit B_PAD_UP, c
	jr nz, .up
	bit B_PAD_DOWN, c
	jr nz, .down
	; Left/right switch pages, preserving the row where possible.
	bit B_PAD_LEFT, c
	jr nz, .previous
	add PO_PAGE_SIZE
	cp b
	jr c, .move
	and -PO_PAGE_SIZE
	cp b
	jr c, .last
	ld a, [wPO_Cursor]
	and PO_PAGE_SIZE - 1
	jr .move
.previous
	sub PO_PAGE_SIZE
	jr nc, .move
	ld a, b
	dec a
	and -PO_PAGE_SIZE
	ld c, a
	ld a, [wPO_Cursor]
	add c
	cp b
	jr c, .move
.last
	ld a, b
	dec a
	jr .move
.up
	and a
	jr z, .last
	dec a
	jr .move
.down
	inc a
	cp b
	jr c, .move
	xor a
.move
	ld hl, wPO_Cursor
	cp [hl]
	jr z, .tick
	ld b, [hl]
	ld [hl], a
	xor b
	and -PO_PAGE_SIZE
	jr z, .local
	ld a, [wPO_RosterCommand]
	cp PO_CMD_LISTPAGE
	jr nz, .local
	; Only a page boundary needs a network trip. Discard the old
	; selection so the server knows this was deliberate navigation.
	xor a
	ld [wPO_SelectedID], a
	jmp .refresh
.local
	call PO_SelectTrainer
	call PO_DrawRoster
.tick
	ld hl, wPO_RequestTimer
	dec [hl]
	jr nz, .input
	jmp .refresh

.select
	ld a, [wPO_PeerCount]
	and a
	jmp z, .refresh
	ret
.leave
	ld a, [wPO_Mode]
	cp PO_MODE_LEGACY
	jr nz, .back
	call PO_ConfirmLeave
	jmp nz, .refresh
.back
	xor a
	ret

PO_BeginPoll:
	; VBlank may have sampled a new press just before the menu polls.
	; Save that edge as well as any taps during the adapter transfer.
	xor a
	ldh [hJoypadSum], a
	call GetJoypad
	ldh a, [hJoyPressed]
	ld [wPO_QueuedInput], a
	ret

PO_EndPoll:
	ld hl, wPO_QueuedInput
	ldh a, [hJoypadSum]
	or [hl]
	ld [hl], a
	ld a, PO_REFRESH_FRAMES
	ld [wPO_RequestTimer], a
	ret

PO_LobbyInput:
	call DelayFrame
	call JoyTextDelay_AllowRepeat
	call GetMenuJoypad
	ld hl, wPO_QueuedInput
	or [hl]
	ld [hl], 0
	ret

PO_ResetInput:
	xor a
	ld [wPO_Choice], a
	ld [wPO_QueuedInput], a
	jmp GetJoypad

PO_IndexTrainers:
	ld a, [wPO_RosterCommand]
	cp PO_CMD_LISTPAGE
	jr nz, .legacy
	ld a, [wPO_PageCursor]
	ld [wPO_Cursor], a
	; The server clears the anchor when the previous selection left.
	; Suppress an A press queued during that poll, even on ID reuse.
	ld a, [wPO_PageAnchor]
	ld [wPO_SelectedID], a
	ld a, [wPO_PageTotal]
	ld [wPO_PeerCount], a
	and a
	jr z, .empty
	jr .select
.legacy
; Compact the roster in place, omitting our own server ID. Re-anchor
; the cursor by ID so a departure above it cannot change the selection.
	xor a
	ld [wPO_PeerCount], a
	ld hl, wPO_Users
	ld d, h
	ld e, l
	ld a, [wPO_UserCount]
	and a
	jr z, .empty
	ld b, a
.loop
	push bc
	ld bc, PO_USER_SIZE
	ld a, [wPO_UserID]
	cp [hl]
	jr nz, .peer
	add hl, bc
	jr .next
.peer
	ld a, [wPO_SelectedID]
	cp [hl]
	ld a, [wPO_PeerCount]
	jr nz, .copy
	ld [wPO_Cursor], a
.copy
	inc a
	ld [wPO_PeerCount], a
	rst CopyBytes
.next
	pop bc
	dec b
	jr nz, .loop
	ld a, [wPO_PeerCount]
	and a
	jr z, .empty
	ld hl, wPO_Cursor
	cp [hl]
	jr z, .clamp
	jr nc, .select
.clamp
	dec a
	ld [hl], a
.select
	ld a, [wPO_SelectedID]
	push af
	call PO_SelectTrainer
	pop af
	ld hl, wPO_SelectedID
	cp [hl]
	ret z
	ld hl, wPO_QueuedInput
	res B_PAD_A, [hl]
	ret
.empty
	xor a
	ld [wPO_SelectedID], a
	ld [wPO_Cursor], a
	ret

PO_SelectTrainer:
	ld a, [wPO_Cursor]
	call PO_TrainerAt
	ld a, [hli]
	ld [wPO_SelectedID], a
	ld d, h
	ld e, l
	inc hl
	inc hl
	; fallthrough
PO_SaveTrainer:
; de = two-byte trainer ID, hl = fixed-length name
	push hl
	ld hl, wPO_TargetPlayerID
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hl], a
	pop hl
	ld de, wPO_TargetName
	ld bc, PLAYER_NAME_LENGTH
	rst CopyBytes
	ld hl, wPO_TargetName
	ld c, PLAYER_NAME_LENGTH - 1
	jmp PO_TerminateName

PO_TrainerAt:
	ld b, a
	ld a, [wPO_RosterCommand]
	cp PO_CMD_LISTPAGE
	ld a, b
	ld hl, wPO_Users
	jr nz, .index
	and PO_PAGE_SIZE - 1
	ld hl, wPO_PageUsers
.index
	ld bc, PO_USER_SIZE
	jmp AddNTimes

PO_ChooseActivity:
	call PO_ResetInput
	call PO_DrawActivities
	call PO_PickOption
	jr c, .cancel
	ld a, [wPO_Choice]
	assert PO_CMD_TRADEUSER == PO_CMD_BATTLEUSER + 1
	add PO_CMD_BATTLEUSER
	ret
.cancel
	xor a
	ret

PO_ConfirmLeave:
	call PO_ResetInput
	call PO_DrawLeave
	call PO_PickOption
	jr c, .stay
	ld a, [wPO_Choice]
	xor 1 ; Stay = nz, Leave = z
	ret
.stay
	or 1
	ret

PO_PickOption:
	call PO_LobbyInput
	call PO_OptionKey
	ret c
	ret nz
	jr PO_PickOption

PO_OptionKey:
; Carry = B, nz = A, z = keep choosing.
	bit B_PAD_B, a
	scf
	ret nz
	bit B_PAD_A, a
	jr nz, .confirm
	and PAD_UP | PAD_DOWN
	ret z
	ld a, [wPO_Choice]
	xor 1
	ld [wPO_Choice], a
	call PO_DrawSelection
	xor a
	ret
.confirm
	or 1
	ret

PO_AnswerInvite:
	call PO_ResetInput
	call PO_DrawInvite
	ld a, PO_REFRESH_FRAMES
	ld [wPO_RequestTimer], a
.loop
	call PO_LobbyInput
	call PO_OptionKey
	jr c, PO_Reject
	jr nz, .answer
	; Notice a withdrawn invite without requiring the player to answer it.
	ld hl, wPO_RequestTimer
	dec [hl]
	jr nz, .loop
	call PO_PollReply
	ret c
	jr z, .loop
	ret
.answer
	ld a, [wPO_Choice]
	and a
	jr nz, PO_Reject
	ld b, PO_REPLY_ACCEPT
	call PO_SetReply
	ret c
	ret nz
	; fallthrough
PO_WaitForReply:
	call PO_ResetInput
	ld a, PO_INVITE_SECONDS
	ld [wPO_WaitSeconds], a
	call PO_DrawWaiting
PO_WaitForPartner:
	; wPO_SelectedID is zero until a Link Code search finds a partner.
	ldh a, [hVBlankCounter]
	ld [wPO_InviteFrame], a
.loop
	call PO_LobbyInput
	bit B_PAD_B, a
	jr nz, .cancel
	; Count time spent redrawing and polling the adapter as well.
	ld hl, wPO_InviteFrame
	ldh a, [hVBlankCounter]
	sub [hl]
	cp PO_REFRESH_FRAMES
	jr c, .loop
	ld a, [hl]
	add PO_REFRESH_FRAMES
	ld [hl], a
	call PO_PollReply
	ret c
	ret nz
	ld hl, wPO_WaitSeconds
	dec [hl]
	jr z, .timeout
	call PO_DrawCountdown
	jr .loop
.timeout
	ld a, [wPO_SelectedID]
	and a
	jr z, .no_match
	call PO_Reject
	ret c
	call PO_ShowTimeout
	xor a
	ret
.no_match
	call PO_ShowNoMatch
	xor a
	ret
.cancel
	ld a, [wPO_SelectedID]
	and a
	ret z ; MENU cancels an unmatched search, even if a pair just formed
PO_Reject:
	ld b, PO_REPLY_REJECT
	call PO_SetReply
	ret c
	xor a
	ret

PO_PollReply:
	call PO_BeginPoll
	ld a, [wPO_SelectedID]
	and a
	jr z, .search
	ld b, PO_REPLY_WAIT
	call PO_SetReply
	jr .done
.search
	call PO_FindCodePartner
.done
	ret c
	push af ; z while waiting, nz while in a room
	call PO_EndPoll
	pop af
	ret
