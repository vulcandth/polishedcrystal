; Pokémon Snap — Wildlife 1
; Music by Ikuko Mimori

Music_SnapWildlife1:
	channel_count 4
	channel 1, Music_SnapWildlife1_Ch1
	channel 2, Music_SnapWildlife1_Ch2
	channel 3, Music_SnapWildlife1_Ch3
	channel 4, Music_SnapWildlife1_Ch4

Music_SnapWildlife1_Ch1:
	tempo 159
	volume 7, 7
.loop:
	duty_cycle 2
	note_type 6, 5, 1
	sound_call .phrase2
	rest 16
	rest 16
	rest 16
	volume_envelope 5, 1
	pitch_slide 1, 5, A#
	note F_, 2
	rest 1
	volume_envelope 4, 1
	pitch_slide 1, 5, D_
	note G#, 2
	rest 8
	volume_envelope 5, 1
	pitch_slide 1, 5, A_
	note E_, 2
	rest 1
	volume_envelope 4, 1
	pitch_slide 1, 5, C#
	note G_, 2
	rest 16
	rest 11
	sound_call .phrase3
	sound_call .phrase1
	rest 16
	sound_call .phrase1
	rest 12
	volume_envelope 5, 1
	pitch_slide 1, 5, F#
	note C#, 2
	rest 1
	volume_envelope 4, 1
	pitch_slide 1, 4, A#
	note E_, 2
	volume_envelope 5, 1
	pitch_slide 1, 5, F#
	note C#, 2
	rest 1
	volume_envelope 4, 1
	pitch_slide 1, 4, A#
	note E_, 2
	rest 16
	rest 16
	rest 16
	rest 16
	rest 3
	sound_call .phrase3
	rest 3
	volume_envelope 5, 1
	octave 5
	pitch_slide 1, 6, D_
	note A_, 2
	rest 1
	volume_envelope 4, 1
	octave 6
	pitch_slide 1, 5, F#
	note C_, 2
	rest 1
	volume_envelope 5, 1
	sound_call .phrase2
	rest 1
	volume_envelope 5, 1
	sound_call .phrase2
	rest 2
	volume_envelope 5, 1
	sound_call .phrase2
	rest 16
	rest 4
	sound_jump .loop

.phrase1:
	rest 9
	volume_envelope 5, 1
	octave 4
	pitch_slide 1, 5, D_
	note A_, 2
	rest 1
	volume_envelope 4, 1
	octave 5
	pitch_slide 1, 4, F#
	note C_, 2
	rest 16
	rest 16
	sound_ret

.phrase2:
	octave 4
	pitch_slide 1, 5, D_
	note A_, 2
	rest 1
	volume_envelope 4, 1
	octave 5
	pitch_slide 1, 4, F#
	note C_, 2
	sound_ret

.phrase3:
	volume_envelope 5, 1
	pitch_slide 1, 6, D_
	note A_, 2
	rest 1
	volume_envelope 4, 1
	octave 6
	pitch_slide 1, 5, F#
	note C_, 2
	sound_ret

Music_SnapWildlife1_Ch2:
.loop:
	note_type 6, 8, 3
	rest 16
	rest 16
	rest 8
	duty_cycle 2
	volume_envelope 5, 1
	octave 4
	pitch_slide 1, 5, C_
	sound_call .phrase1
	rest 16
	rest 10
	volume_envelope 5, 1
	pitch_slide 1, 5, D_
	sound_call .phrase2
	rest 10
	volume_envelope 5, 1
	pitch_slide 1, 5, C_
	sound_call .phrase1
	rest 16
	rest 16
	rest 11
	volume_envelope 5, 1
	pitch_slide 1, 5, D_
	sound_call .phrase2
	rest 16
	rest 16
	rest 16
	rest 14
	volume_envelope 5, 1
	pitch_slide 1, 5, C_
	note G_, 2
	rest 1
	volume_envelope 4, 1
	pitch_slide 1, 4, E_
	note A#, 2
	rest 1
	volume_envelope 3, 1
	pitch_slide 1, 4, C#
	note G_, 2
	rest 3
	sound_jump .loop

.phrase1:
	note G_, 2
	rest 1
	volume_envelope 4, 1
	pitch_slide 1, 4, E_
	note A#, 2
	rest 1
	volume_envelope 3, 1
	pitch_slide 1, 4, C#
	note G_, 2
	rest 16
	rest 16
	rest 16
	sound_ret

.phrase2:
	note A_, 2
	rest 1
	volume_envelope 4, 1
	octave 5
	pitch_slide 1, 4, F#
	note C_, 2
	rest 1
	volume_envelope 3, 1
	octave 4
	pitch_slide 1, 4, D#
	note A_, 2
	rest 16
	sound_ret

Music_SnapWildlife1_Ch3:
.loop:
	note_type 6, 1, 0
	rest 14
	volume_envelope 2, 1
	octave 6
	pitch_slide 1, 6, G_
	sound_call .phrase1
	note F_, 2
	rest 1
	pitch_slide 1, 5, G#
	note D_, 2
	rest 16
	rest 8
	note F#, 2
	rest 1
	pitch_slide 1, 6, D#
	note A_, 2
	rest 16
	rest 16
	rest 16
	rest 16
	rest 7
	octave 5
	pitch_slide 1, 6, D#
	note A#, 2
	rest 1
	octave 6
	pitch_slide 1, 5, G_
	note C#, 2
	rest 3
	octave 5
	pitch_slide 1, 6, D#
	note A#, 2
	rest 1
	octave 6
	pitch_slide 1, 5, G_
	note C#, 2
	rest 16
	rest 16
	rest 13
	pitch_slide 1, 7, D#
	note A#, 2
	rest 1
	octave 7
	pitch_slide 1, 6, G_
	note C#, 2
	rest 1
	octave 6
	pitch_slide 1, 6, E_
	note A#, 2
	rest 16
	rest 16
	rest 16
	rest 16
	rest 6
	pitch_slide 1, 6, G_
	sound_call .phrase1
	note F_, 2
	rest 1
	pitch_slide 1, 5, G#
	note D_, 2
	rest 16
	rest 16
	rest 16
	rest 6
	sound_jump .loop

.phrase1:
	note D_, 2
	rest 1
	note F_, 2
	rest 1
	pitch_slide 1, 5, G#
	note D_, 2
	pitch_slide 1, 6, G_
	note D_, 2
	rest 1
	note F_, 2
	rest 1
	pitch_slide 1, 5, G#
	note D_, 2
	pitch_slide 1, 6, G_
	note D_, 2
	rest 1
	sound_ret

Music_SnapWildlife1_Ch4:
	toggle_noise 7
	drum_speed 6
.loop:
	rest 5
	drum_note 10, 16
	rest 16
	rest 16
	rest 16
	rest 11
	drum_note 10, 8
	drum_note 10, 16
	rest 3
	drum_note 10, 10
	drum_note 10, 16
	rest 16
	rest 16
	rest 14
	drum_note 10, 16
	rest 8
	drum_note 10, 16
	rest 14
	drum_note 10, 6
	drum_note 10, 5
	drum_note 10, 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 12
	sound_jump .loop
