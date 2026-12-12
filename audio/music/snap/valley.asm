; Pokémon Snap — Valley
; Music by Ikuko Mimori

Music_SnapValley:
	channel_count 4
	channel 1, Music_SnapValley_Ch1
	channel 2, Music_SnapValley_Ch2
	channel 3, Music_SnapValley_Ch3
	channel 4, Music_SnapValley_Ch4

Music_SnapValley_Ch1:
	tempo 159
	volume 7, 7
	vibrato 14, 1, 4
	note_type 12, 8, 3
	rest 15
	duty_cycle 2
	volume_envelope 6, 4
	octave 4
	note A_, 1
	volume_envelope 7, 7
	pitch_slide 1, 4, D_
	note E_, 11
	rest 5
.loop:
	note_type 12, 8, 3
	rest 2
	duty_cycle 1
	volume_envelope 6, 2
	octave 3
	sound_call .phrase2
	rest 2
	volume_envelope 6, 2
	sound_call .phrase2
	rest 2
	note A_, 2
	rest 2
	note A_, 2
	note A_, 2
	volume_envelope 6, 2
	note E_, 2
	rest 2
	volume_envelope 7, 2
	sound_call .phrase1
	volume_envelope 6, 2
	note E_, 2
	rest 2
	volume_envelope 7, 2
	note E_, 2
	note A_, 1
	note B_, 1
	octave 4
	note C_, 1
	duty_cycle 2
	note D_, 1
	volume_envelope 7, 4
	note E_, 9
	rest 1
	duty_cycle 1
	volume_envelope 7, 2
	octave 3
	sound_call .phrase1
	volume_envelope 6, 2
	note G_, 2
	rest 2
	volume_envelope 7, 2
	note G_, 2
	rest 2
	note F_, 2
	rest 2
	note F_, 2
	note F_, 2
	volume_envelope 6, 2
	note F_, 2
	rest 2
	volume_envelope 7, 2
	note F_, 2
	duty_cycle 2
	volume_envelope 7, 4
	sound_call .phrase3
	volume_envelope 7, 7
	note E_, 7
	rest 3
	duty_cycle 1
	volume_envelope 7, 2
	octave 3
	note E_, 2
	duty_cycle 2
	volume_envelope 6, 0
	octave 4
	note E_, 16
	note E_, 16
	volume_envelope 5, 6
	note A_, 8
	note G#, 8
	volume_envelope 6, 6
	note G_, 8
	note F#, 8
	rest 2
	duty_cycle 1
	volume_envelope 7, 2
	octave 3
	note A_, 2
	rest 2
	note A_, 2
	rest 2
	note A_, 2
	rest 2
	note A_, 2
	rest 2
	note G_, 2
	rest 2
	note G_, 2
	rest 2
	note G_, 2
	rest 2
	note G_, 2
	rest 2
	note A_, 2
	rest 2
	note A_, 2
	rest 2
	note A_, 2
	rest 2
	note A_, 2
	duty_cycle 2
	volume_envelope 7, 4
	sound_call .phrase3
	volume_envelope 7, 7
	pitch_slide 1, 4, D_
	note E_, 7
	rest 3
	duty_cycle 1
	volume_envelope 7, 2
	octave 3
	note A_, 2
	rest 1
	duty_cycle 2
	volume_envelope 6, 3
	note E_, 3
	duty_cycle 1
	volume_envelope 7, 2
	note A_, 1
	note B_, 1
	octave 4
	note C_, 1
	octave 3
	note A_, 1
	duty_cycle 2
	volume_envelope 7, 4
	octave 4
	note E_, 5
	rest 1
	volume_envelope 7, 2
	note E_, 2
	note F#, 2
	rest 2
	volume_envelope 6, 2
	octave 3
	note G_, 1
	volume_envelope 7, 2
	octave 4
	note G_, 1
	volume_envelope 6, 2
	note A_, 1
	volume_envelope 7, 2
	note G_, 1
	note F_, 2
	rest 1
	volume_envelope 6, 2
	octave 3
	note D_, 2
	volume_envelope 7, 2
	octave 4
	note D_, 1
	duty_cycle 1
	octave 3
	note A_, 1
	note B_, 1
	volume_envelope 7, 4
	octave 4
	note C_, 4
	duty_cycle 2
	note D_, 4
	note E_, 4
	duty_cycle 1
	volume_envelope 7, 2
	sound_call .phrase4
	octave 4
	sound_call .phrase4
	note B_, 1
	octave 4
	note C_, 1
	duty_cycle 2
	note D_, 1
	note F_, 1
	note E_, 1
	note D_, 1
	note E_, 1
	volume_envelope 6, 2
	note G#, 1
	volume_envelope 7, 2
	note E_, 1
	note D#, 1
	note D_, 1
	duty_cycle 1
	note C_, 1
	octave 3
	note A_, 1
	octave 4
	note C_, 1
	volume_envelope 7, 4
	octave 3
	note A_, 5
	volume_envelope 7, 2
	note G#, 1
	volume_envelope 6, 2
	note G_, 1
	volume_envelope 6, 4
	note E_, 4
	rest 4
	duty_cycle 2
	octave 4
	note A_, 1
	volume_envelope 7, 7
	pitch_slide 1, 4, D_
	note E_, 11
	rest 5
	sound_jump .loop

.phrase1:
	note E_, 2
	rest 2
	note A_, 2
	rest 2
	note A_, 2
	note A_, 2
	volume_envelope 6, 2
	note E_, 2
	rest 2
	volume_envelope 7, 2
	note E_, 2
	rest 2
	note G_, 2
	rest 2
	note G_, 2
	note G_, 2
	sound_ret

.phrase2:
	note E_, 2
	rest 2
	note E_, 2
	rest 2
	note E_, 2
	rest 2
	volume_envelope 7, 2
	note E_, 2
	sound_ret

.phrase3:
	octave 4
	note E_, 1
	volume_envelope 6, 4
	note A_, 1
	volume_envelope 7, 4
	note E_, 1
	volume_envelope 6, 4
	note A_, 1
	sound_ret

.phrase4:
	note C_, 1
	duty_cycle 2
	volume_envelope 6, 2
	octave 3
	note E_, 1
	duty_cycle 1
	volume_envelope 7, 2
	note A_, 1
	sound_ret

Music_SnapValley_Ch2:
	note_type 12, 8, 3
	rest 16
	rest 16
.loop:
	note_type 12, 8, 3
	rest 2
	duty_cycle 2
	volume_envelope 4, 2
	octave 3
	note C_, 2
	rest 2
	volume_envelope 5, 2
	note C_, 2
	rest 2
	sound_call .phrase4
	sound_call .phrase4
	sound_call .phrase1
	note E_, 2
	rest 2
	note E_, 2
	note E_, 2
	sound_call .phrase1
	note E_, 2
	volume_envelope 4, 2
	note A_, 1
	note B_, 1
	octave 4
	note C_, 1
	note D_, 1
	volume_envelope 4, 4
	note E_, 9
	rest 1
	volume_envelope 5, 2
	octave 3
	note E_, 2
	rest 2
	note E_, 2
	note E_, 2
	sound_call .phrase4
	note D_, 2
	rest 2
	note D_, 2
	note D_, 2
	volume_envelope 4, 2
	note D_, 2
	rest 2
	volume_envelope 5, 2
	note D_, 2
	rest 2
	note C_, 2
	rest 2
	note C_, 2
	note C_, 2
	sound_call .phrase4
	octave 2
	note B_, 2
	rest 2
	note B_, 2
	note B_, 2
	volume_envelope 4, 2
	note B_, 2
	rest 2
	volume_envelope 5, 2
	note B_, 2
	volume_envelope 4, 7
	sound_call .phrase2
	note G_, 2
	note F#, 2
	volume_envelope 4, 4
	note E_, 2
	volume_envelope 5, 4
	note C_, 2
	octave 3
	note A_, 2
	volume_envelope 4, 7
	sound_call .phrase2
	note G_, 2
	note F#, 2
	note E_, 2
	note D_, 2
	note C_, 2
	rest 2
	volume_envelope 5, 2
	octave 3
	sound_call .phrase3
	note D_, 2
	rest 2
	note D_, 2
	rest 2
	note D_, 2
	rest 2
	note D_, 2
	rest 2
	sound_call .phrase3
	note E_, 2
	rest 2
	note E_, 2
	rest 2
	note E_, 2
	rest 2
	note E_, 2
	rest 1
	volume_envelope 4, 3
	note C_, 3
	note E_, 3
	rest 1
	note D_, 3
	note D_, 3
	volume_envelope 4, 2
	note D_, 2
	volume_envelope 4, 3
	note D_, 3
	rest 1
	note D_, 3
	rest 1
	note D_, 3
	rest 16
	rest 5
	volume_envelope 4, 4
	note C_, 4
	note D_, 4
	octave 2
	note B_, 4
	note B_, 4
	rest 16
	rest 16
	sound_jump .loop

.phrase1:
	volume_envelope 4, 2
	note C_, 2
	rest 2
	volume_envelope 5, 2
	note C_, 2
	rest 2
	note E_, 2
	rest 2
	note E_, 2
	note E_, 2
	volume_envelope 4, 2
	note C_, 2
	rest 2
	volume_envelope 5, 2
	note C_, 2
	rest 2
	sound_ret

.phrase2:
	octave 4
	note A_, 4
	volume_envelope 5, 4
	note E_, 2
	volume_envelope 4, 4
	note A_, 2
	volume_envelope 4, 7
	note G#, 4
	volume_envelope 5, 4
	note E_, 2
	volume_envelope 4, 4
	note G#, 2
	volume_envelope 5, 7
	note G_, 4
	volume_envelope 5, 4
	note E_, 2
	sound_ret

.phrase3:
	note E_, 2
	rest 2
	note E_, 2
	rest 2
	note E_, 2
	rest 2
	note E_, 2
	rest 2
	sound_ret

.phrase4:
	volume_envelope 4, 2
	note C_, 2
	rest 2
	volume_envelope 5, 2
	note C_, 2
	rest 2
	sound_ret

Music_SnapValley_Ch3:
	note_type 12, 1, 13
	octave 2
	pitch_slide 1, 2, E_
	sound_call .phrase1
	sound_call .phrase4
	rest 1
.loop:
	note_type 12, 1, 13
	octave 2
	pitch_slide 1, 2, E_
	sound_call .phrase1
	sound_call .phrase4
	rest 1
	volume_envelope 1, 13
	octave 1
	sound_call .phrase3
	note E_, 2
	octave 1
	note A_, 3
	rest 1
	octave 2
	note C_, 2
	note E_, 2
.repeat1:
	note C_, 3
	rest 1
	note E_, 2
	note G_, 2
	note C_, 3
	rest 1
	note E_, 2
	note G_, 2
	sound_loop 2, .repeat1
	sound_call .phrase2
.repeat2:
	octave 1
	note F_, 3
	rest 1
	note A_, 2
	octave 2
	note C_, 2
	sound_loop 2, .repeat2
	octave 1
	note E_, 3
	rest 1
	note G#, 2
	note B_, 2
	note G#, 3
	rest 1
	note B_, 2
	octave 2
	note E_, 2
	octave 1
	note A_, 4
	octave 2
	note C_, 2
	note E_, 2
	octave 1
	note B_, 4
	octave 2
	note D_, 2
	note E_, 2
	note C_, 4
	note E_, 2
	note G_, 2
	note A_, 2
	note G_, 2
	note E_, 2
	note C_, 2
	sound_call .phrase5
	octave 1
	note B_, 2
	octave 2
	note C_, 2
	note D_, 2
	note E_, 2
	note C_, 2
	note D_, 2
	note E_, 2
	note G_, 2
	note A_, 2
	note G_, 2
	note F_, 2
	note E_, 2
	sound_call .phrase2
	octave 1
	sound_call .phrase3
	note E_, 2
	octave 1
	note A_, 2
	octave 2
	note E_, 2
	note C_, 2
	octave 1
	note E_, 2
	note A_, 2
	octave 2
	note C_, 2
	note D_, 2
	note E_, 2
	octave 1
	note G#, 2
	octave 2
	note E_, 2
	note D_, 2
	octave 1
	note B_, 2
	note G_, 2
	note B_, 2
	octave 2
	note D_, 2
	note E_, 2
	note D_, 2
	sound_call .phrase5
	sound_call .phrase5
	note A_, 2
	note G_, 2
	note F_, 2
	note C_, 2
	note E_, 2
	note D_, 2
	note F_, 2
	note E_, 2
	note A_, 2
	note G#, 2
	note B_, 2
	octave 1
	note A_, 3
	rest 16
	rest 13
	sound_jump .loop

.phrase1:
	note G_, 1
	rest 1
	volume_envelope 2, 13
	octave 3
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	volume_envelope 1, 13
	octave 2
	pitch_slide 1, 2, E_
	note G_, 1
	rest 1
	volume_envelope 2, 13
	octave 3
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	volume_envelope 1, 13
	octave 2
	pitch_slide 1, 2, E_
	note G_, 1
	rest 1
	volume_envelope 2, 13
	octave 3
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	volume_envelope 1, 13
	octave 2
	pitch_slide 1, 2, E_
	note G_, 1
	sound_ret

.phrase2:
	octave 1
	note A_, 3
	rest 1
	octave 2
	note C_, 2
	note E_, 2
	octave 1
	note A_, 3
	rest 1
	octave 2
	note C_, 2
	note E_, 2
	octave 1
	note G_, 3
	rest 1
	note B_, 2
	octave 2
	note D_, 2
	octave 1
	note G_, 3
	rest 1
	note B_, 2
	octave 2
	note D_, 2
	sound_ret

.phrase3:
	note A_, 3
	rest 1
	octave 2
	note C_, 2
	note E_, 2
	octave 1
	note A_, 3
	rest 1
	octave 2
	note C_, 2
	note E_, 2
	octave 1
	note A_, 3
	rest 1
	octave 2
	note C_, 2
	sound_ret

.phrase4:
	rest 1
	volume_envelope 2, 13
	octave 3
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note D_, 1
	sound_ret

.phrase5:
	octave 1
	note A_, 2
	note B_, 2
	octave 2
	note C_, 2
	note D_, 2
	sound_ret

Music_SnapValley_Ch4:
	toggle_noise 7
	drum_speed 12
	rest 16
	rest 16
.loop:
	rest 2
	drum_note 4, 4
	drum_note 4, 4
	drum_note 4, 4
	drum_note 4, 4
	drum_note 4, 4
	drum_note 4, 4
	drum_note 4, 4
	drum_note 4, 2
	sound_call .phrase2
	sound_call .phrase1
	drum_note 7, 3
	drum_note 4, 1
	sound_call .phrase1
	drum_note 7, 4
	drum_note 12, 4
	drum_note 7, 4
	drum_note 12, 4
	drum_note 7, 4
	drum_note 12, 4
	drum_note 7, 4
	drum_note 12, 4
	drum_note 7, 2
	drum_note 4, 2
	sound_call .phrase3
	drum_note 1, 4
	sound_call .phrase3
	drum_note 1, 4
	sound_call .phrase2
	sound_jump .loop

.phrase1:
	drum_note 12, 4
	drum_note 7, 4
	drum_note 12, 4
	drum_note 7, 4
	drum_note 12, 4
	drum_note 7, 4
	drum_note 12, 4
	drum_note 7, 3
	drum_note 4, 1
	drum_note 12, 4
	drum_note 7, 4
	drum_note 12, 4
	drum_note 7, 4
	drum_note 12, 4
	drum_note 7, 4
	drum_note 12, 4
	drum_note 7, 4
	drum_note 12, 4
	drum_note 7, 4
	drum_note 12, 4
	drum_note 7, 4
	drum_note 12, 4
	drum_note 7, 4
	drum_note 12, 4
	sound_ret

.phrase2:
	drum_note 12, 4
	drum_note 7, 4
	drum_note 12, 4
	drum_note 7, 4
	drum_note 12, 4
	drum_note 7, 4
	drum_note 12, 4
	drum_note 7, 4
	sound_ret

.phrase3:
	drum_note 1, 4
	drum_note 1, 4
	drum_note 1, 4
	drum_note 1, 3
	drum_note 1, 2
	drum_note 1, 3
	drum_note 1, 4
	drum_note 1, 4
	sound_ret
