; Mobile transport for the original link trade menus in engine/link/link.asm.
; Carry returns to the lobby. A nonzero wPO_LinkError selects a notice.
PO_TradeIdle:
	call PO_PollReply
	jmp c, PO_RecordLinkError
	ldh a, [hVBlankCounter]
	ld [wPO_TradePollFrame], a
	ret nz
	ld a, PO_ERROR_TRADE_ENDED
	jmp PO_SetLinkError

PO_CloseTrade:
	call PO_Reject
	jmp c, PO_RecordLinkError
	scf ; left voluntarily
	ret

PO_TradeBadInfo:
	ld a, PO_ERROR_BADINFO
	jmp PO_SetLinkError

PO_CheckTrade:
	; The transfer has already moved mail in SRAM, but the party hasn't
	; been saved yet. Roll back the mail if the final check fails.
	call PO_ExchangeTurn
	jr c, .restore
	ld a, [wOtherPlayerLinkAction]
	ld hl, wPlayerLinkAction
	cp [hl]
	ret z
	call PO_TradeBadInfo
.restore
	farcall RestorePartyMonMail
	scf
	ret

PO_RefreshTradeParties:
	call PO_UploadProfile
	jmp c, PO_RecordLinkError
	; Each full profile is four acknowledged chunks. Account for version
	; wrap, and never show a half-updated party to the other player.
	ld c, 120
.wait
	push bc
	call PO_GetInfoVersion
	jr c, .error
	pop bc
	ld hl, wPO_LastGetInfoVersion
	sub [hl]
	cp PO_PROFILE_CHUNKS
	jr z, .ready
	jr nc, PO_TradeBadInfo
	push bc
	ld c, 30
	call DelayFrames
	pop bc
	dec c
	jr nz, .wait
	ld a, PO_ERROR_TIMEOUT
	jmp PO_SetLinkError
.ready
	call PO_DownloadProfile
	jmp c, PO_RecordLinkError
	and a
	ret
.error
	pop hl
	jmp PO_RecordLinkError
