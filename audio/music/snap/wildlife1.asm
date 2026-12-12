; Pokémon Snap — Wildlife 1
; Music by Ikuko Mimori

Music_SnapWildlife1:
	channel_count 1
	channel 3, Music_SnapWildlife1_Ch3

Music_SnapWildlife1_Ch3:
	tempo 159
	volume 7, 7
.loop:
	note_type 6, 2, 14
	sound_call .phrase3
	rest 9
	pitch_slide 1, 5, F#
	sound_call .phrase1
	sound_call .phrase4
	rest 1
	pitch_slide 1, 4, E_
	note G_, 2
	rest 5
	octave 5
	pitch_slide 1, 5, G_
	note F_, 2
	rest 1
	pitch_slide 1, 5, F_
	note G#, 2
	rest 4
	pitch_slide 1, 5, A#
	note F#, 2
	rest 1
	pitch_slide 1, 5, F_
	note A_, 2
	rest 2
	pitch_slide 1, 5, E_
	note G_, 2
	rest 16
	rest 11
	note A_, 2
	rest 1
	octave 6
	pitch_slide 1, 5, A_
	note C_, 2
	rest 9
	sound_call .phrase3
	rest 5
	octave 4
	note A_, 2
	sound_call .phrase2
	rest 8
	pitch_slide 1, 5, D_
	note A#, 2
	rest 1
	octave 5
	pitch_slide 1, 4, A_
	note C#, 2
	rest 3
	octave 4
	pitch_slide 1, 5, D_
	note A#, 2
	rest 1
	octave 5
	pitch_slide 1, 4, A_
	note C#, 2
	rest 5
	sound_call .phrase4
	rest 1
	pitch_slide 1, 4, E_
	note G_, 2
	rest 10
	note A_, 2
	rest 1
	octave 5
	pitch_slide 1, 4, A_
	note C_, 2
	rest 16
	rest 1
	pitch_slide 1, 6, D_
	note A#, 2
	rest 1
	octave 6
	pitch_slide 1, 5, A_
	note C#, 2
	rest 1
	octave 5
	pitch_slide 1, 5, F#
	note A#, 2
	rest 16
	rest 3
	pitch_slide 1, 5, D#
	note C#, 2
	rest 1
	pitch_slide 1, 5, C#
	note E_, 2
	pitch_slide 1, 5, D#
	note C#, 2
	rest 1
	pitch_slide 1, 5, C#
	note E_, 2
	rest 16
	rest 6
	octave 4
	note A_, 2
	sound_call .phrase2
	rest 11
	octave 5
	pitch_slide 1, 5, F#
	sound_call .phrase1
	note A_, 2
	rest 1
	octave 6
	pitch_slide 1, 5, A_
	note C_, 2
	rest 3
	octave 5
	note A_, 2
	rest 1
	octave 6
	pitch_slide 1, 5, A_
	note C_, 2
	rest 1
	sound_call .phrase3
	rest 1
	sound_call .phrase3
	rest 2
	sound_call .phrase3
	rest 9
	sound_call .phrase4
	rest 1
	pitch_slide 1, 4, E_
	note G_, 2
	rest 3
	sound_jump .loop

.phrase1:
	note D_, 2
	rest 1
	pitch_slide 1, 5, C#
	note F_, 2
	rest 1
	pitch_slide 1, 4, A#
	note D_, 2
	pitch_slide 1, 5, F#
	note D_, 2
	rest 1
	pitch_slide 1, 5, C#
	note F_, 2
	rest 1
	pitch_slide 1, 4, A#
	note D_, 2
	pitch_slide 1, 5, F#
	note D_, 2
	rest 1
	pitch_slide 1, 5, C#
	note F_, 2
	rest 1
	pitch_slide 1, 4, A#
	note D_, 2
	rest 2
	sound_ret

.phrase2:
	rest 1
	octave 5
	pitch_slide 1, 4, A_
	note C_, 2
	rest 1
	octave 4
	pitch_slide 1, 4, F#
	note A_, 2
	sound_ret

.phrase3:
	octave 4
	note A_, 2
	rest 1
	octave 5
	pitch_slide 1, 4, A_
	note C_, 2
	sound_ret

.phrase4:
	octave 4
	pitch_slide 1, 4, A_
	note G_, 2
	rest 1
	pitch_slide 1, 4, G_
	note A#, 2
	sound_ret
