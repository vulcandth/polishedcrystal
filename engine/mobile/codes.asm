; Polished Online destinations. A public list and a private room share
; the roster flow. Link Codes skip the list and ask both players to agree.
DEF PO_SEARCH_SECONDS EQU 60

PO_ProbeMenu:
	; A single command byte leaves an older server's stream aligned.
	call PO_EnterMenu
	jmp nc, TC_Probe
	ld a, b
	cp PO_SIGNAL_ERROR
	jr nz, .fail
	ld a, [wPO_Content]
	cp PO_ERROR_UNKNCMD
	jr nz, .fail
	ld a, PO_MODE_LEGACY
	ld [wPO_Mode], a
	; Do not advertise a player expecting a private connection without
	; first offering a way to leave. B also leaves without uploading.
	call PO_ResetInput
	call PO_DrawPublicOnly
	call PO_PickOption
	jr c, .leave
	ld a, [wPO_Choice]
	and a
	ret
.leave
	or 1
	ret
.fail
	scf
	ret

PO_EnterMenu:
	; Release any pending pair and leave the room. Keep the last menu
	; selection, but never reuse the previous code or trainer ID.
	xor a
	ld [wPO_Mode], a
	ld [wPO_Cursor], a
	ld [wPO_SelectedID], a
	ld [wPO_CodeLength], a
	ld hl, wPO_Code
	ld bc, PO_CODE_LENGTH
	rst ByteFill
	ld a, PO_CMD_MENU
	lb bc, 1, 1
	jmp PO_ExchangeFixed

PO_JoinLobby:
	; A public JOIN sends eight zeroes. Room and link codes are eight
	; numeric bytes, so 0000 0000 is distinct from joining the public list.
	ld a, [wPO_Mode]
	cp PO_MODE_LINK
	jr nz, .join
	ld a, [wPO_Activity]
.join
	ld [wPO_Content], a
	ld hl, wPO_Code
	ld de, wPO_Content + 1
	ld bc, PO_CODE_LENGTH
	rst CopyBytes
	ld a, PO_CMD_JOIN
	lb bc, PO_CODE_LENGTH + 2, 1
	jmp PO_ExchangeFixed

PO_FindCodePartner:
	; A zero byte while searching, otherwise one ordinary trainer card.
	ld a, PO_CMD_FINDPARTNER
	ld b, 1
	call PO_ExchangeData
	ret c
	ld a, [wPO_ResponseSize]
	cp 2
	jr nz, .card
	ld a, [wPO_Content]
	and a
	ret z
	jmp PO_Disconnected
.card
	cp 1 + PO_USER_SIZE
	jmp nz, PO_Disconnected
	ld a, [wPO_Content]
	and a
	jmp z, PO_Disconnected
	ld hl, wPO_UserID
	cp [hl]
	jmp z, PO_Disconnected
	or 1
	ret

; Returns nz with host and client IDs in wPO_Content, z to disconnect,
; or carry on a network error. No profile is fetched before a code match.
PO_FindPartner:
	ld a, [wPO_Mode]
	and a
	jr z, .menu
	cp PO_MODE_LINK
	jr z, .back ; a one-to-one link ends at the menu
.roster
	call PO_FindByRoster
	ret c
	ret nz
	ld a, [wPO_Mode]
	cp PO_MODE_LEGACY
	ret z
.back
	call PO_EnterMenu
	ret c
.menu
	call PO_ChooseLobby
	and a
	ret z
	ld [wPO_Mode], a
	cp PO_MODE_CORNER
	jr nz, .lobby
	xor a
	ld [wPO_GuestReady], a
	call TC_Visit
	ret c
	jr .back
.lobby
	cp PO_MODE_PUBLIC
	jr z, .join
	cp PO_MODE_ROOM
	jr z, .code
.activity
	call PO_ChooseActivity
	jr z, .cancel
	ld [wPO_Activity], a
.code
	call PO_EnterCode
	jr nz, .join
	ld a, [wPO_Mode]
	cp PO_MODE_LINK
	jr z, .activity
.cancel
	xor a
	ld [wPO_Mode], a
	jr .menu
.join
	; A cancelled code entry or a visit to Trade Corner must never
	; trigger a guest profile upload. Wait for a live destination.
	ld a, [wPO_GuestReady]
	and a
	jr nz, .ready
	call PO_ShowJoining
	call PO_UploadProfile
	jr c, .error
.ready
	call PO_JoinLobby
	jr c, .error
	ld a, [wPO_Mode]
	cp PO_MODE_LINK
	jr nz, .roster
	call PO_SearchLinkCode
	jr c, .error
	jr z, .back
	ret

.error
	ld a, b
	and a
	scf
	ret z
	ld a, [wPO_Content]
	cp PO_ERROR_TIMEOUT
	jr nz, .notice
	ld a, [wPO_SelectedID]
	and a
	jr nz, .reply_timeout
	call PO_ShowNoMatch
	jr .back
.reply_timeout
	call PO_ShowTimeout
	jr .back
.notice
	call PO_ShowError
	jr .back

PO_SearchLinkCode:
	call PO_ResetInput
	ld a, PO_SEARCH_SECONDS
	ld [wPO_WaitSeconds], a
	call PO_DrawSearch
	call PO_WaitForPartner
	ret c
	ret z
	ld a, [wPO_Content]
	ld [wPO_SelectedID], a
	ld de, wPO_Content + 1
	ld hl, wPO_Content + 3
	call PO_SaveTrainer
	jmp PO_AnswerInvite

PO_ChooseLobby:
	call PO_ResetInput
.draw
	call PO_DrawMenu
.input
	call PO_LobbyInput
	bit B_PAD_B, a
	jr nz, .leave
	bit B_PAD_A, a
	jr nz, .select
	and PAD_UP | PAD_DOWN
	jr z, .input
	ld hl, wPO_MenuCursor
	bit B_PAD_UP, a
	jr z, .down
	dec [hl]
	jr .wrap
.down
	inc [hl]
.wrap
	ld a, [hl]
	and 3
	ld [hl], a
	jr .draw
.select
	ld a, [wPO_MenuCursor]
	inc a
	cp 4 ; Leave on the public-only menu
	ret nz
	ld a, [wTC_Enabled]
	and a
	ld a, PO_MODE_CORNER
	ret nz
.leave
	call PO_ConfirmLeave
	jr nz, PO_ChooseLobby
	xor a
	ret
