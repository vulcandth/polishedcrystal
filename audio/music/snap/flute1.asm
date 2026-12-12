; Pokémon Snap — Poké Flute 1
; Music by Ikuko Mimori
; Step down the wave level on the same pitch for a short release.

Music_SnapFlute1:
	channel_count 1
	channel 3, Music_SnapFlute1_Ch3

Music_SnapFlute1_Ch3:
	tempo 159
	volume 7, 7
.loop:
	note_type 6, 1, 14
	octave 4
	sound_call .phrase1
	volume_envelope 1, 14
	sound_call .phrase1
	volume_envelope 1, 14
	octave 5
	note C_, 16
	octave 4
	note G_, 8
	octave 5
	note E_, 8
	octave 4
	note G_, 4
	note F_, 4
	note E_, 4
	note C_, 4
	octave 5
	note D_, 8
	note E_, 12
	note F_, 4
	note E_, 8
	octave 4
	note C_, 4
	note D_, 4
	note E_, 4
	note G_, 4
	octave 5
	note F_, 8
	note G_, 4
	note F_, 4
	note E_, 4
	note D_, 4
	note E_, 4
	note F_, 4
	note G_, 4
	volume_envelope 2, 14
	note G_, 2
	volume_envelope 3, 14
	note G_, 2
	volume_envelope 1, 14
	note C_, 4
	volume_envelope 2, 14
	note C_, 2
	volume_envelope 3, 14
	note C_, 2
	volume_envelope 1, 14
	note E_, 8
	note D_, 2
	note E_, 2
	note D_, 2
	note E_, 2
	note D_, 1
	note E_, 2
	note D_, 1
	note C_, 2
	note D_, 2
	note C_, 4
	volume_envelope 2, 14
	note C_, 2
	volume_envelope 3, 14
	note C_, 2
	volume_envelope 1, 14
	octave 6
	note C_, 2
	volume_envelope 2, 14
	note C_, 2
	volume_envelope 3, 14
	note C_, 4
	rest 8
	sound_jump .loop

.phrase1:
	note C_, 8
	note G_, 2
	volume_envelope 2, 14
	note G_, 2
	volume_envelope 3, 14
	note G_, 4
	volume_envelope 1, 14
	note G_, 2
	volume_envelope 2, 14
	note G_, 2
	volume_envelope 3, 14
	note G_, 4
	sound_ret
