; Optional follower cosmetics must not evict a live object's palette or crowd
; the current sprite budget. The jump itself does not depend on this result.
; Carry = room for a shadow. Preserve the parent's BC.
CanSpawnFollowerShadow:
	push bc
	call FindFirstEmptyObjectStruct
	jr nc, .done
	call .CheckOAM
	jr nc, .done
	call .CheckScanlines
	jr nc, .done
	farcall CanAllocateFollowerShadowPalette
.done
	pop bc
	ret

.CheckOAM:
	; Count live object footprints, not just the previous frame's emitted OAM:
	; the latter may already have omitted an object when the buffer was full.
	ld d, 2 ; the proposed shadow
	ld a, [wCurWeather]
	ld hl, wOverworldWeatherCooldown
	or [hl]
	ld hl, hUsedWeatherSpriteIndex
	or [hl]
	jr z, .objects
	ld a, [hl] ; last weather entry, in bytes; reserve at least one
	srl a
	srl a
	inc a
	add d
	ld d, a
.objects
	ld bc, wObjectStructs
	ld e, NUM_OBJECT_STRUCTS
.loop
	call DoesObjectHaveASprite
	jr z, .next
	ld hl, OBJECT_FLAGS1
	add hl, bc
	bit INVISIBLE_F, [hl]
	jr nz, .next
	inc hl
	bit OFF_SCREEN_F, [hl]
	jr nz, .next
	ld hl, OBJECT_FACING
	add hl, bc
	ld a, [hl]
	; An uninitialized visible object has no reliable footprint yet.
	cp NUM_FACINGS
	jr nc, .deny
	push bc
	ld l, a
	ld h, 0
	add hl, hl
	ld bc, Facings
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [hl]
	pop bc
	add d
	ld d, a
	cp OAM_COUNT + 1
	jr nc, .deny
.next
	ld hl, OBJECT_LENGTH
	add hl, bc
	ld b, h
	ld c, l
	dec e
	jr nz, .loop
	scf
	ret
.deny
	and a
	ret

.CheckScanlines:
	; Inspect the last emitted frame over both possible shadow offsets (12/14).
	; Include horizontally invisible entries: hardware selection only tests Y.
	; Counting the still-grounded follower too deliberately errs toward omission.
	ldh a, [rLCDC]
	bit B_LCDC_OBJ_SIZE, a
	jr nz, .scanline_deny ; this footprint check is for the overworld's 8x8 mode
	ld a, [wFollowerSpriteY]
	ld hl, wPlayerBGMapOffsetY
	add [hl]
	add OAM_Y_OFS - 4 + 12
	ld d, a
	ld e, 10 ; eight rows, plus the two-pixel offset difference
.line
	ld a, d
	sub OAM_Y_OFS
	cp SCREEN_HEIGHT_PX
	jr nc, .next_line
	ld hl, wShadowOAM
	lb bc, OAM_COUNT, 0
.entry
	ld a, d
	sub [hl]
	cp TILE_WIDTH
	jr nc, .next_entry
	inc c
	ld a, c
	cp 9 ; two proposed entries must fit under the limit of ten
	jr nc, .scanline_deny
.next_entry
	inc l
	inc l
	inc l
	inc l
	dec b
	jr nz, .entry
.next_line
	inc d
	dec e
	jr nz, .line
	scf
	ret
.scanline_deny
	and a
	ret
