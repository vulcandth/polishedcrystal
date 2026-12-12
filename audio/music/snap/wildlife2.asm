; Pokémon Snap — Wildlife 2
; Music by Ikuko Mimori

Music_SnapWildlife2:
	channel_count 1
	channel 3, Music_SnapWildlife2_Ch3

Music_SnapWildlife2_Ch3:
	tempo 159
	volume 7, 7
.loop:
	note_type 6, 2, 14
	octave 4
	note A_, 2
	rest 1
	octave 5
	pitch_slide 1, 4, A_
	note C_, 2
	rest 16
	rest 16
	rest 1
	pitch_slide 1, 5, E_
	sound_call .phrase1
	note D_, 2
	rest 16
	octave 4
	pitch_slide 1, 4, A_
	note G_, 2
	rest 1
	pitch_slide 1, 4, G_
	note A#, 2
	rest 1
	pitch_slide 1, 4, E_
	note G_, 2
	rest 16
	rest 12
	octave 5
	pitch_slide 1, 5, E_
	sound_call .phrase1
	note D_, 2
	rest 12
	pitch_slide 1, 5, D_
	note C_, 2
	rest 1
	pitch_slide 1, 5, C_
	note D#, 2
	rest 2
	octave 4
	pitch_slide 1, 5, C#
	note B_, 2
	rest 1
	octave 5
	note D_, 2
	rest 13
	octave 4
	note A_, 2
	sound_call .phrase2
	rest 9
	note A_, 2
	rest 1
	octave 5
	pitch_slide 1, 4, A_
	note C_, 2
	rest 16
	rest 14
	pitch_slide 1, 5, E_
	note D_, 2
	rest 1
	pitch_slide 1, 5, D_
	note F_, 2
	octave 4
	pitch_slide 1, 4, A_
	note G_, 1
	octave 5
	note D_, 2
	octave 4
	pitch_slide 1, 4, G_
	note A#, 2
	rest 1
	pitch_slide 1, 4, E_
	note G_, 2
	rest 16
	rest 16
	octave 5
	note A_, 2
	rest 1
	octave 6
	pitch_slide 1, 5, A_
	note C_, 2
	rest 16
	rest 7
	octave 5
	pitch_slide 1, 5, D#
	note C#, 2
	rest 1
	pitch_slide 1, 5, C#
	note E_, 2
	rest 5
	pitch_slide 1, 5, D#
	note C#, 2
	rest 1
	pitch_slide 1, 5, C#
	note E_, 2
	rest 16
	rest 16
	rest 8
	octave 4
	note A_, 2
	sound_call .phrase2
	rest 10
	octave 5
	pitch_slide 1, 5, E_
	sound_call .phrase1
	note D_, 2
	rest 11
	note A_, 2
	rest 1
	octave 6
	pitch_slide 1, 5, A_
	note C_, 2
	rest 13
	octave 5
	pitch_slide 1, 5, E_
	note D_, 2
	rest 1
	pitch_slide 1, 5, D_
	note F_, 2
	rest 1
	note D_, 2
	rest 5
	note A_, 2
	rest 1
	octave 6
	pitch_slide 1, 5, A_
	note C_, 2
	rest 6
	octave 4
	pitch_slide 1, 4, A_
	note G_, 2
	rest 1
	pitch_slide 1, 4, G_
	note A#, 2
	rest 1
	pitch_slide 1, 4, E_
	note G_, 2
	rest 14
	sound_jump .loop

.phrase1:
	note D_, 2
	rest 1
	pitch_slide 1, 5, D_
	note F_, 2
	rest 1
	note D_, 2
	pitch_slide 1, 5, E_
	note D_, 2
	rest 1
	pitch_slide 1, 5, D_
	note F_, 2
	rest 1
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
