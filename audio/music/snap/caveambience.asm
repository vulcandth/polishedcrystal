; Pokémon Snap — Cave Ambience
; Music by Ikuko Mimori

Music_SnapCaveAmbience:
	channel_count 3
	channel 1, Music_SnapCaveAmbience_Ch1
	channel 2, Music_SnapCaveAmbience_Ch2
	channel 3, Music_SnapCaveAmbience_Ch3

Music_SnapCaveAmbience_Ch1:
	tempo 159
	volume 7, 7
.loop:
	note_type 6, 8, 3
	rest 7
	duty_cycle 2
	sound_call .phrase2
	rest 10
	sound_call .phrase3
	rest 1
	volume_envelope 6, 1
	pitch_slide 1, 4, A#
	note E_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 4, G#
	note E_, 2
	rest 14
	sound_call .phrase5
	rest 15
	sound_call .phrase2
	rest 16
	rest 6
	sound_call .phrase3
	sound_call .phrase4
	rest 16
	rest 16
	rest 7
	volume_envelope 4, 1
	octave 4
	pitch_slide 1, 5, E_
	note A#, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 5, D_
	note A#, 2
	rest 7
	volume_envelope 6, 1
	pitch_slide 1, 4, A#
	note E_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 4, G#
	note E_, 2
	rest 16
	rest 10
	volume_envelope 6, 1
	pitch_slide 1, 5, F_
	note B_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 5, D#
	note B_, 2
	rest 16
	rest 5
	volume_envelope 4, 1
	note F_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 4, A_
	note F_, 2
	rest 14
	volume_envelope 5, 1
	pitch_slide 1, 4, G_
	note C#, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 4, F_
	note C#, 2
	rest 11
	sound_call .phrase3
	volume_envelope 3, 1
	pitch_slide 1, 4, A#
	note E_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 4, G#
	note E_, 2
	rest 12
	sound_call .phrase4
	rest 16
	rest 1
	sound_call .phrase2
	rest 13
	sound_call .phrase1
	rest 9
	volume_envelope 5, 1
	pitch_slide 1, 4, G_
	note C#, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 4, F_
	note C#, 2
	rest 14
	sound_call .phrase6
	sound_call .phrase5
	rest 13
	sound_call .phrase2
	rest 15
	volume_envelope 5, 1
	pitch_slide 1, 4, G_
	note C#, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 4, F_
	note C#, 2
	rest 16
	rest 4
	volume_envelope 7, 1
	pitch_slide 1, 4, A#
	note E_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 4, G#
	note E_, 2
	rest 6
	volume_envelope 6, 1
	pitch_slide 1, 4, A#
	note E_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 4, G#
	note E_, 2
	rest 10
	volume_envelope 5, 1
	pitch_slide 1, 5, E_
	note A#, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 5, D_
	note A#, 2
	rest 16
	rest 4
	sound_call .phrase6
	sound_call .phrase1
	rest 16
	rest 4
	sound_call .phrase4
	rest 11
	sound_call .phrase2
	rest 10
	sound_jump .loop

.phrase1:
	volume_envelope 5, 1
	pitch_slide 1, 5, E_
	note A#, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 5, D_
	note A#, 2
	rest 16
	rest 5
	volume_envelope 4, 1
	pitch_slide 1, 4, A#
	note E_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 4, G#
	note E_, 2
	sound_ret

.phrase2:
	volume_envelope 5, 1
	octave 4
	pitch_slide 1, 4, G_
	note C#, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 4, F_
	note C#, 2
	sound_ret

.phrase3:
	volume_envelope 5, 1
	pitch_slide 1, 5, F_
	note B_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 5, D#
	note B_, 2
	rest 16
	sound_ret

.phrase4:
	volume_envelope 6, 1
	octave 5
	pitch_slide 1, 5, A#
	note E_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 5, G#
	note E_, 2
	sound_ret

.phrase5:
	volume_envelope 4, 1
	octave 5
	pitch_slide 1, 5, A#
	note E_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 5, G#
	note E_, 2
	sound_ret

.phrase6:
	volume_envelope 5, 1
	pitch_slide 1, 5, F_
	note B_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 5, D#
	note B_, 2
	rest 9
	sound_ret

Music_SnapCaveAmbience_Ch2:
.loop:
	duty_cycle 2
	note_type 6, 7, 1
	octave 4
	pitch_slide 1, 5, D#
	note A_, 2
	rest 1
	sound_call .phrase1
	rest 16
	rest 7
	volume_envelope 6, 1
	pitch_slide 1, 5, C#
	note G_, 2
	rest 1
	volume_envelope 2, 1
	note G_, 2
	rest 16
	rest 15
	sound_call .phrase2
	rest 7
	sound_call .phrase3
	rest 16
	sound_call .phrase2
	rest 16
	rest 6
	sound_call .phrase2
	rest 13
	volume_envelope 7, 1
	pitch_slide 1, 4, F#
	note C_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 4, E_
	note C_, 2
	rest 16
	rest 16
	rest 14
	sound_call .phrase2
	rest 16
	rest 16
	rest 14
	volume_envelope 7, 1
	pitch_slide 1, 4, A#
	note E_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 4, G#
	note E_, 2
	rest 13
	sound_call .phrase3
	rest 16
	rest 1
	sound_call .phrase3
	rest 5
	sound_call .phrase2
	sound_call .phrase3
	rest 12
	volume_envelope 5, 1
	octave 5
	pitch_slide 1, 5, A#
	note E_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 5, G#
	note E_, 2
	rest 16
	rest 5
	volume_envelope 7, 1
	octave 4
	pitch_slide 1, 4, A#
	note E_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 4, G#
	note E_, 2
	rest 16
	rest 16
	rest 16
	volume_envelope 5, 1
	pitch_slide 1, 5, D#
	note A_, 2
	rest 1
	sound_call .phrase1
	rest 16
	rest 2
	volume_envelope 4, 1
	pitch_slide 1, 5, D_
	note G#, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 5, C_
	note G#, 2
	rest 16
	rest 1
	sound_jump .loop

.phrase1:
	volume_envelope 2, 1
	pitch_slide 1, 5, C#
	note A_, 2
	rest 16
	rest 7
	volume_envelope 7, 1
	pitch_slide 1, 4, A#
	note E_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 4, G#
	note E_, 2
	sound_ret

.phrase2:
	volume_envelope 7, 1
	pitch_slide 1, 4, A#
	note E_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 4, G#
	note E_, 2
	rest 16
	sound_ret

.phrase3:
	volume_envelope 5, 1
	pitch_slide 1, 5, D#
	note A_, 2
	rest 1
	volume_envelope 2, 1
	pitch_slide 1, 5, C#
	note A_, 2
	rest 16
	sound_ret

Music_SnapCaveAmbience_Ch3:
.loop:
	note_type 6, 1, 0
	rest 16
	rest 16
	rest 2
	volume_envelope 2, 1
	octave 6
	pitch_slide 1, 6, G#
	note D_, 2
	rest 16
	rest 16
	rest 9
	octave 5
	pitch_slide 1, 6, D_
	note G#, 2
	rest 16
	rest 9
	pitch_slide 1, 6, C#
	note G_, 2
	rest 16
	rest 1
	pitch_slide 1, 6, D_
	note G#, 2
	rest 16
	rest 5
	octave 6
	pitch_slide 1, 6, G#
	note D_, 2
	rest 16
	rest 6
	octave 5
	pitch_slide 1, 6, D_
	note G#, 2
	rest 16
	rest 16
	rest 8
	pitch_slide 1, 6, C#
	note G_, 2
	rest 16
	rest 16
	rest 7
	octave 6
	pitch_slide 1, 6, A_
	note D#, 2
	rest 16
	rest 16
	rest 16
	rest 8
	octave 5
	pitch_slide 1, 6, C#
	note G_, 2
	rest 16
	rest 3
	pitch_slide 1, 6, D_
	note G#, 2
	rest 16
	rest 10
	octave 6
	pitch_slide 1, 6, G#
	note D_, 2
	rest 16
	pitch_slide 1, 6, G#
	note D_, 2
	rest 16
	rest 16
	rest 3
	octave 5
	pitch_slide 1, 6, C#
	note G_, 2
	rest 16
	rest 16
	rest 16
	rest 1
	octave 6
	pitch_slide 1, 6, G#
	note D_, 2
	rest 16
	rest 16
	rest 16
	rest 16
	octave 5
	pitch_slide 1, 6, D#
	note A_, 2
	rest 12
	octave 6
	pitch_slide 1, 6, G#
	note D_, 2
	rest 16
	rest 10
	octave 5
	pitch_slide 1, 6, C#
	note G_, 2
	rest 16
	rest 6
	pitch_slide 1, 6, D_
	note G#, 2
	rest 16
	rest 16
	rest 8
	sound_jump .loop
