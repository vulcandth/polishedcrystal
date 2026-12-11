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
	duty_cycle 1
	note_type 8, 11, 2
	octave 4
	note D_, 1
	rest 1
	volume_envelope 11, 4
	note G_, 10
	sound_ret

Music_SnapKeyItem_Ch2:
	duty_cycle 0
	note_type 8, 8, 2
	octave 3
	note B_, 1
	rest 1
	volume_envelope 8, 4
	octave 4
	note D_, 10
	sound_ret

Music_SnapKeyItem_Ch3:
	note_type 8, 1, 0
	octave 3
	note G_, 1
	rest 1
	note G_, 10
	sound_ret
