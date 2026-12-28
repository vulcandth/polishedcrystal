	const_def

	const mobiletradeanim_next_command
MACRO mobiletradeanim_next
	db mobiletradeanim_next_command ; 00
ENDM

	const mobiletradeanim_end_command
MACRO mobiletradeanim_end
	db mobiletradeanim_end_command ; 01
ENDM

	const mobiletradeanim_showadapter_command
MACRO mobiletradeanim_showadapter
	db mobiletradeanim_showadapter_command ; 02
ENDM

	const mobiletradeanim_givetrademon1_command
MACRO mobiletradeanim_givetrademon1
	db mobiletradeanim_givetrademon1_command ; 03
ENDM

	const mobiletradeanim_transfer_command
MACRO mobiletradeanim_transfer
	db mobiletradeanim_transfer_command ; 04
ENDM

	const mobiletradeanim_gettrademon1_command
MACRO mobiletradeanim_gettrademon1
	db mobiletradeanim_gettrademon1_command ; 05
ENDM

	const mobiletradeanim_showotmonfromtrade_command
MACRO mobiletradeanim_showotmonfromtrade
	db mobiletradeanim_showotmonfromtrade_command ; 06
ENDM

	const mobiletradeanim_showplayermontobesent_command
MACRO mobiletradeanim_showplayermontobesent
	db mobiletradeanim_showplayermontobesent_command ; 07
ENDM

	const mobiletradeanim_fadetoblack_command
MACRO mobiletradeanim_fadetoblack
	db mobiletradeanim_fadetoblack_command ; 08
ENDM
