; Pokémon Snap — Wildlife 2
; Music by Ikuko Mimori

Music_SnapWildlife2:
	channel_count 3
	channel 1, Music_SnapWildlife2_Ch1
	channel 2, Music_SnapWildlife2_Ch2
	channel 4, Music_SnapWildlife2_Ch4

Music_SnapWildlife2_Ch1:
	tempo 159
	volume 7, 7
.loop:
	duty_cycle 2
	note_type 6, 5, 1
	sound_call .phrase3
	rest 16
	rest 16
	rest 1
	volume_envelope 5, 1
	pitch_slide 1, 5, G_
	note D_, 2
	rest 1
	sound_call .phrase1
	rest 16
	sound_call .phrase2
	rest 16
	rest 12
	volume_envelope 5, 1
	octave 5
	pitch_slide 1, 5, G_
	note D_, 2
	rest 1
	sound_call .phrase1
	rest 12
	volume_envelope 5, 1
	pitch_slide 1, 5, F_
	note C_, 2
	rest 1
	volume_envelope 4, 1
	pitch_slide 1, 4, A_
	note D#, 2
	rest 2
	volume_envelope 5, 1
	octave 4
	pitch_slide 1, 5, E_
	note B_, 2
	rest 1
	volume_envelope 4, 1
	octave 5
	pitch_slide 1, 4, G#
	note D_, 2
	rest 13
	volume_envelope 5, 1
	sound_call .phrase3
	rest 1
	volume_envelope 3, 1
	octave 4
	pitch_slide 1, 4, D#
	note A_, 2
	rest 9
	volume_envelope 5, 1
	pitch_slide 1, 5, D_
	note A_, 2
	rest 1
	volume_envelope 4, 1
	octave 5
	pitch_slide 1, 4, F#
	note C_, 2
	rest 16
	rest 14
	volume_envelope 5, 1
	pitch_slide 1, 5, G_
	note D_, 2
	rest 1
	volume_envelope 4, 1
	note F_, 2
	volume_envelope 5, 1
	octave 4
	pitch_slide 1, 5, C_
	note G_, 1
	volume_envelope 3, 1
	octave 5
	pitch_slide 1, 4, G#
	note D_, 2
	volume_envelope 4, 1
	octave 4
	pitch_slide 1, 4, E_
	note A#, 2
	rest 1
	volume_envelope 3, 1
	pitch_slide 1, 4, C#
	note G_, 2
	rest 16
	rest 16
	volume_envelope 5, 1
	octave 5
	pitch_slide 1, 6, D_
	note A_, 2
	rest 1
	volume_envelope 4, 1
	octave 6
	pitch_slide 1, 5, F#
	note C_, 2
	rest 16
	rest 7
	volume_envelope 5, 1
	octave 5
	pitch_slide 1, 5, F#
	note C#, 2
	rest 1
	volume_envelope 4, 1
	pitch_slide 1, 4, A#
	note E_, 2
	rest 5
	volume_envelope 5, 1
	pitch_slide 1, 5, F#
	note C#, 2
	rest 1
	volume_envelope 4, 1
	pitch_slide 1, 4, A#
	note E_, 2
	rest 16
	rest 16
	rest 8
	volume_envelope 5, 1
	sound_call .phrase3
	rest 1
	volume_envelope 3, 1
	octave 4
	pitch_slide 1, 4, D#
	note A_, 2
	rest 10
	volume_envelope 5, 1
	octave 5
	pitch_slide 1, 5, G_
	note D_, 2
	rest 1
	sound_call .phrase1
	rest 11
	sound_call .phrase4
	rest 13
	volume_envelope 5, 1
	octave 5
	pitch_slide 1, 5, G_
	note D_, 2
	rest 1
	volume_envelope 4, 1
	note F_, 2
	rest 1
	volume_envelope 3, 1
	pitch_slide 1, 4, G#
	note D_, 2
	rest 5
	sound_call .phrase4
	rest 6
	sound_call .phrase2
	rest 14
	sound_jump .loop

.phrase1:
	volume_envelope 4, 1
	note F_, 2
	rest 1
	volume_envelope 3, 1
	pitch_slide 1, 4, G#
	note D_, 2
	volume_envelope 5, 1
	pitch_slide 1, 5, G_
	note D_, 2
	rest 1
	volume_envelope 4, 1
	note F_, 2
	rest 1
	volume_envelope 3, 1
	pitch_slide 1, 4, G#
	note D_, 2
	sound_ret

.phrase2:
	volume_envelope 5, 1
	octave 4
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
	sound_ret

.phrase3:
	octave 4
	pitch_slide 1, 5, D_
	note A_, 2
	rest 1
	volume_envelope 4, 1
	octave 5
	pitch_slide 1, 4, F#
	note C_, 2
	sound_ret

.phrase4:
	volume_envelope 5, 1
	pitch_slide 1, 6, D_
	note A_, 2
	rest 1
	volume_envelope 4, 1
	octave 6
	pitch_slide 1, 5, F#
	note C_, 2
	sound_ret

Music_SnapWildlife2_Ch2:
.loop:
	note_type 6, 8, 3
	rest 5
	duty_cycle 2
	volume_envelope 2, 1
	octave 4
	pitch_slide 1, 5, D_
	note A_, 2
	rest 1
	octave 5
	pitch_slide 1, 4, F#
	note C_, 2
	rest 16
	rest 16
	rest 1
	pitch_slide 1, 5, G_
	note D_, 2
	sound_call .phrase1
	rest 16
	octave 4
	pitch_slide 1, 5, C_
	note G_, 2
	rest 1
	pitch_slide 1, 4, E_
	note A#, 2
	rest 1
	pitch_slide 1, 4, C#
	note G_, 2
	rest 16
	rest 12
	octave 5
	pitch_slide 1, 5, G_
	note D_, 2
	sound_call .phrase1
	rest 12
	pitch_slide 1, 5, F_
	note C_, 2
	rest 1
	pitch_slide 1, 4, A_
	note D#, 2
	rest 2
	octave 4
	pitch_slide 1, 5, E_
	note B_, 2
	rest 1
	octave 5
	pitch_slide 1, 4, G#
	note D_, 2
	rest 13
	sound_call .phrase2
	octave 4
	pitch_slide 1, 4, D#
	note A_, 2
	rest 9
	pitch_slide 1, 5, D_
	note A_, 2
	rest 1
	octave 5
	pitch_slide 1, 4, F#
	note C_, 2
	rest 16
	rest 14
	pitch_slide 1, 5, G_
	note D_, 2
	rest 1
	note F_, 2
	octave 4
	pitch_slide 1, 5, C_
	note G_, 1
	octave 5
	pitch_slide 1, 4, G#
	note D_, 2
	octave 4
	pitch_slide 1, 4, E_
	note A#, 2
	rest 1
	pitch_slide 1, 4, C#
	note G_, 2
	rest 16
	rest 16
	octave 5
	pitch_slide 1, 6, D_
	note A_, 2
	rest 1
	octave 6
	pitch_slide 1, 5, F#
	note C_, 2
	rest 16
	rest 7
	octave 5
	pitch_slide 1, 5, F#
	note C#, 2
	rest 1
	pitch_slide 1, 4, A#
	note E_, 2
	rest 5
	pitch_slide 1, 5, F#
	note C#, 2
	rest 1
	pitch_slide 1, 4, A#
	note E_, 2
	rest 16
	rest 16
	rest 8
	sound_call .phrase2
	octave 4
	pitch_slide 1, 4, D#
	note A_, 2
	rest 10
	octave 5
	pitch_slide 1, 5, G_
	note D_, 2
	sound_call .phrase1
	rest 11
	pitch_slide 1, 6, D_
	note A_, 2
	rest 1
	octave 6
	pitch_slide 1, 5, F#
	note C_, 2
	rest 13
	octave 5
	pitch_slide 1, 5, G_
	note D_, 2
	rest 1
	note F_, 2
	rest 1
	pitch_slide 1, 4, G#
	note D_, 2
	rest 5
	pitch_slide 1, 6, D_
	note A_, 2
	rest 1
	octave 6
	pitch_slide 1, 5, F#
	note C_, 2
	rest 6
	octave 4
	pitch_slide 1, 5, C_
	note G_, 2
	rest 1
	pitch_slide 1, 4, E_
	note A#, 2
	rest 1
	pitch_slide 1, 4, C#
	note G_, 2
	rest 9
	sound_jump .loop

.phrase1:
	rest 1
	note F_, 2
	rest 1
	pitch_slide 1, 4, G#
	note D_, 2
	pitch_slide 1, 5, G_
	note D_, 2
	rest 1
	note F_, 2
	rest 1
	pitch_slide 1, 4, G#
	note D_, 2
	sound_ret

.phrase2:
	octave 4
	pitch_slide 1, 5, D_
	note A_, 2
	rest 1
	octave 5
	pitch_slide 1, 4, F#
	note C_, 2
	rest 1
	sound_ret

Music_SnapWildlife2_Ch4:
	toggle_noise 7
	drum_speed 6
.loop:
	rest 9
	sound_call .phrase1
	rest 16
	rest 16
	rest 13
	drum_note 10, 16
	rest 16
	rest 16
	rest 14
	drum_note 10, 16
	rest 4
	drum_note 10, 16
	rest 16
	rest 16
	drum_note 10, 6
	sound_call .phrase1
	rest 2
	sound_jump .loop

.phrase1:
	drum_note 10, 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	sound_ret
