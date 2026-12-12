; Pokémon Snap — Well Done!
; Music by Ikuko Mimori

Music_SnapWellDone:
	channel_count 2
	channel 1, Music_SnapWellDone_Ch1
	channel 2, Music_SnapWellDone_Ch2

Music_SnapWellDone_Ch1:
	tempo 147
	volume 7, 7
	duty_cycle 2
	note_type 4, 6, 2
	octave 2
	note G_, 1
	note B_, 1
	octave 3
	note D_, 1
	note F#, 1
	note G_, 1
	note B_, 1
	octave 4
	note D_, 1
	note F#, 1
	volume_envelope 6, 3
	note G_, 9
	rest 1
	sound_ret

Music_SnapWellDone_Ch2:
	duty_cycle 2
	note_type 4, 4, 2
	octave 2
	note E_, 1
	note G_, 1
	note B_, 1
	octave 3
	note D_, 1
	note E_, 1
	note G_, 1
	note B_, 1
	octave 4
	note D_, 1
	volume_envelope 4, 3
	note E_, 9
	rest 1
	sound_ret
