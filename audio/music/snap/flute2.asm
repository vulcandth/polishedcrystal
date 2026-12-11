; Pokémon Snap — Poké Flute 2
; Music by Ikuko Mimori

Music_SnapFlute2:
	channel_count 2
	channel 1, Music_SnapFlute2_Ch1
	channel 2, Music_SnapFlute2_Ch2

Music_SnapFlute2_Ch1:
	tempo 159
	volume 7, 7
	vibrato 10, 2, 4
	duty_cycle 2
	note_type 6, 8, 6
	octave 3
	note C_, 5
	rest 3
	octave 4
	note C_, 2
	rest 3
	note C_, 2
	rest 1
	octave 3
	note G_, 2
	rest 3
	note G_, 1
	rest 1
	note A_, 1
	note G_, 3
	rest 2
	note E_, 3
	rest 5
	note G_, 2
	rest 1
	note A_, 4
	rest 1
	note G_, 2
	rest 1
	note A_, 4
	rest 1
	note G_, 2
	rest 1
	note E_, 4
	rest 1
	note D_, 2
	rest 1
	note E_, 5
	rest 3
	note G_, 4
	rest 4
	note G_, 5
	rest 3
	octave 4
	note G_, 3
	rest 2
	note G_, 3
	rest 5
	note C_, 2
	rest 1
	note D_, 4
	rest 1
	note C_, 2
	sound_call .phrase1
	note G_, 2
	rest 1
	note A_, 5
	octave 4
	note C_, 2
	rest 1
	octave 3
	note A_, 5
	note G_, 2
	rest 1
	note A_, 4
	rest 4
	octave 4
	note E_, 4
	rest 1
	note D_, 2
	rest 1
	note C_, 3
	rest 2
	note C_, 6
	rest 2
	note E_, 2
	sound_call .phrase1
	note G_, 2
	rest 1
	octave 4
	note C_, 3
	rest 5
	note C_, 2
	rest 6
	note C_, 12
	rest 12
	sound_ret

.phrase1:
	rest 1
	note D_, 4
	rest 1
	note C_, 2
	rest 1
	octave 3
	note A_, 4
	rest 1
	sound_ret

Music_SnapFlute2_Ch2:
	vibrato 10, 2, 4
	pitch_offset 1
	note_type 6, 8, 3
	rest 5
	duty_cycle 2
	volume_envelope 3, 4
	octave 3
	note C_, 5
	rest 3
	octave 4
	note C_, 2
	rest 3
	note C_, 2
	rest 1
	octave 3
	note G_, 2
	rest 3
	note G_, 1
	rest 1
	note A_, 1
	note G_, 3
	rest 2
	note E_, 3
	rest 5
	note G_, 2
	rest 1
	note A_, 4
	rest 1
	note G_, 2
	rest 1
	note A_, 4
	rest 1
	note G_, 2
	rest 1
	note E_, 4
	rest 1
	note D_, 2
	rest 1
	note E_, 5
	rest 3
	note G_, 4
	rest 4
	note G_, 5
	rest 3
	octave 4
	note G_, 3
	rest 2
	note G_, 3
	rest 5
	note C_, 2
	rest 1
	note D_, 4
	rest 1
	note C_, 2
	sound_call .phrase1
	note G_, 2
	rest 1
	note A_, 5
	octave 4
	note C_, 2
	rest 1
	octave 3
	note A_, 5
	note G_, 2
	rest 1
	note A_, 4
	rest 4
	octave 4
	note E_, 4
	rest 1
	note D_, 2
	rest 1
	note C_, 3
	rest 2
	note C_, 6
	rest 2
	note E_, 2
	sound_call .phrase1
	note G_, 2
	rest 1
	octave 4
	note C_, 3
	rest 5
	note C_, 2
	rest 6
	note C_, 12
	rest 7
	sound_ret

.phrase1:
	rest 1
	note D_, 4
	rest 1
	note C_, 2
	rest 1
	octave 3
	note A_, 4
	rest 1
	sound_ret
