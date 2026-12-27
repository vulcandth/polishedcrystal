; Tile IDs follow the PNGs in VRAM order.
	const_def
	const PO_TILE_GRID
	const PO_TILE_FADE

	const PO_TILE_NW
	const PO_TILE_N
	const PO_TILE_NE
	const PO_TILE_W
	const PO_TILE_E
	const PO_TILE_SW
	const PO_TILE_S
	const PO_TILE_SE

	DEF PO_TILE_SIGNAL EQU const_value
	const_skip 2 * 2

	const PO_TILE_READY
	const PO_TILE_EMPTY
	const PO_TILE_FAINTED

	DEF PO_TILE_PHONE EQU const_value
	const_skip 4 * 5

	DEF PO_TILE_CORNER EQU const_value
	const_skip 4 * 2 * 2 ; listing, waiting, ready, returned

	DEF PO_NUM_LOBBY_TILES EQU const_value
	assert PO_NUM_LOBBY_TILES <= BATTLEEXTRA_GFX_START

PO_LobbyGFX:
	table_width TILE_SIZE
INCBIN "gfx/mobile/lobby_bg.2bpp"
	assert_table_length PO_TILE_NW
INCBIN "gfx/mobile/lobby_frame.2bpp"
	assert_table_length PO_TILE_SIGNAL
INCBIN "gfx/mobile/lobby_signal.2bpp"
	assert_table_length PO_TILE_READY
INCBIN "gfx/mobile/lobby_party.2bpp"
	assert_table_length PO_TILE_PHONE
INCBIN "gfx/mobile/lobby_phone.2bpp"
	assert_table_length PO_TILE_CORNER
INCBIN "gfx/mobile/trade_corner.2bpp"
	assert_table_length PO_NUM_LOBBY_TILES
