; Pokémon Snap — Key Item
; Music by Ikuko Mimori

Music_SnapKeyItem:
	channel_count 3
	channel 1, Music_SnapKeyItem_Ch1
	channel 2, Music_SnapKeyItem_Ch2
	channel 3, Music_SnapKeyItem_Ch3

Music_SnapKeyItem_Ch1:
	tempo 87
	volume 7, 7
	duty_cycle 2
	note_type 8, 7, 2
	octave 4
	note D_, 2
	volume_envelope 7, 4
	note G_, 10
	sound_ret

Music_SnapKeyItem_Ch2:
	duty_cycle 2
	note_type 8, 5, 2
	octave 3
	note B_, 2
	volume_envelope 5, 4
	octave 4
	note D_, 10
	sound_ret

Music_SnapKeyItem_Ch3:
	note_type 8, 1, 13
	octave 3
	note G_, 1
	rest 1
	note G_, 10
	sound_ret
