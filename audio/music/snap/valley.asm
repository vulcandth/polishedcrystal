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
	vibrato 10, 2, 4
	note_type 12, 8, 3
	rest 15
	duty_cycle 2
	volume_envelope 10, 4
	octave 4
	note A_, 1
	volume_envelope 10, 7
	pitch_slide 1, 4, D_
	note E_, 11
	rest 5
.loop:
	note_type 12, 8, 3
	rest 2
	duty_cycle 1
	volume_envelope 10, 2
	octave 3
.repeat1:
	note E_, 1
	rest 3
	note E_, 1
	rest 3
	note E_, 1
	rest 3
	note E_, 1
	rest 3
	sound_loop 2, .repeat1
	note A_, 1
	rest 3
	note A_, 1
	rest 1
	note A_, 1
	rest 1
	note E_, 1
	rest 3
	sound_call .phrase1
	note G_, 1
	rest 1
	note E_, 1
	rest 3
	note E_, 1
	rest 1
	note A_, 1
	note B_, 1
	octave 4
	note C_, 1
	note D_, 1
	volume_envelope 10, 4
	note E_, 9
	rest 1
	volume_envelope 10, 2
	octave 3
	sound_call .phrase1
	note G_, 1
	rest 1
	note G_, 1
	rest 3
	note G_, 1
	rest 3
	note F_, 1
	rest 3
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 3
	note F_, 1
	sound_call .phrase2
	volume_envelope 10, 7
	note E_, 7
	rest 3
	duty_cycle 1
	volume_envelope 10, 2
	octave 3
	note E_, 1
	rest 1
	duty_cycle 2
	volume_envelope 9, 0
	octave 4
	note E_, 16
	note E_, 16
	volume_envelope 9, 6
	note A_, 8
	note G#, 8
	note G_, 8
	note F#, 8
	rest 2
	duty_cycle 1
	volume_envelope 10, 2
	octave 3
	note A_, 1
	rest 3
	note A_, 1
	rest 3
	note A_, 1
	rest 3
	note A_, 1
	rest 3
	note G_, 1
	rest 3
	note G_, 1
	rest 3
	note G_, 1
	rest 3
	note G_, 1
	rest 3
	note A_, 1
	rest 3
	note A_, 1
	rest 3
	note A_, 1
	rest 3
	note A_, 1
	sound_call .phrase2
	volume_envelope 10, 7
	pitch_slide 1, 4, D_
	note E_, 7
	rest 3
	duty_cycle 1
	volume_envelope 10, 2
	octave 3
	note A_, 1
	rest 2
	volume_envelope 10, 3
	note E_, 1
	rest 2
	volume_envelope 10, 2
	note A_, 1
	note B_, 1
	octave 4
	note C_, 1
	octave 3
	note A_, 1
	volume_envelope 10, 4
	octave 4
	note E_, 5
	rest 1
	volume_envelope 10, 2
	note E_, 1
	rest 1
	note F#, 1
	rest 3
	volume_envelope 10, 3
	octave 3
	note G_, 1
	volume_envelope 10, 2
	octave 4
	note G_, 1
	note A_, 1
	note G_, 1
	note F_, 1
	rest 2
	volume_envelope 10, 3
	octave 3
	note D_, 2
	volume_envelope 10, 2
	octave 4
	note D_, 1
	octave 3
	note A_, 1
	note B_, 1
	volume_envelope 10, 4
	octave 4
	note C_, 4
	note D_, 4
	note E_, 4
	volume_envelope 10, 2
	note C_, 1
	volume_envelope 10, 3
	octave 3
	note E_, 1
	volume_envelope 10, 2
	note A_, 1
	octave 4
	note C_, 1
	volume_envelope 10, 3
	octave 3
	note E_, 1
	volume_envelope 10, 2
	note A_, 1
	note B_, 1
	octave 4
	note C_, 1
	note D_, 1
	note F_, 1
	note E_, 1
	note D_, 1
	note E_, 1
	note G#, 1
	note E_, 1
	note D#, 1
	note D_, 1
	note C_, 1
	octave 3
	note A_, 1
	octave 4
	note C_, 1
	volume_envelope 10, 4
	octave 3
	note A_, 5
	volume_envelope 10, 2
	note G#, 1
	volume_envelope 8, 2
	note G_, 1
	volume_envelope 8, 4
	note E_, 4
	rest 4
	duty_cycle 2
	volume_envelope 10, 4
	octave 4
	note A_, 1
	volume_envelope 10, 7
	pitch_slide 1, 4, D_
	note E_, 11
	rest 5
	sound_jump .loop

.phrase1:
	note E_, 1
	rest 3
	note A_, 1
	rest 3
	note A_, 1
	rest 1
	note A_, 1
	rest 1
	note E_, 1
	rest 3
	note E_, 1
	rest 3
	note G_, 1
	rest 3
	note G_, 1
	rest 1
	sound_ret

.phrase2:
	rest 1
	duty_cycle 2
	volume_envelope 10, 4
	octave 4
	note E_, 1
	note A_, 1
	note E_, 1
	note A_, 1
	sound_ret

Music_SnapValley_Ch2:
	vibrato 10, 2, 4
	note_type 12, 8, 3
	sound_call .phrase3
.loop:
	note_type 12, 8, 3
	rest 2
	duty_cycle 0
	volume_envelope 5, 2
	octave 3
	note C_, 1
	rest 3
	volume_envelope 7, 2
	note C_, 1
	rest 3
	sound_call .phrase4
	sound_call .phrase4
	volume_envelope 5, 2
	sound_call .phrase1
	rest 3
	note E_, 1
	rest 3
	note E_, 1
	rest 1
	note E_, 1
	rest 1
	volume_envelope 5, 2
	sound_call .phrase1
	rest 3
	note E_, 1
	rest 1
	volume_envelope 5, 2
	note A_, 1
	note B_, 1
	octave 4
	note C_, 1
	note D_, 1
	volume_envelope 5, 4
	note E_, 9
	rest 1
	volume_envelope 7, 2
	octave 3
	note E_, 1
	rest 3
	note E_, 1
	rest 1
	note E_, 1
	rest 1
	sound_call .phrase4
	note D_, 1
	rest 3
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	volume_envelope 5, 2
	note D_, 1
	rest 3
	volume_envelope 7, 2
	note D_, 1
	rest 3
	note C_, 1
	rest 3
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	volume_envelope 5, 2
	note C_, 1
	rest 3
	volume_envelope 7, 2
	note C_, 1
	rest 2
	duty_cycle 2
	volume_envelope 3, 4
	octave 4
	note E_, 1
	duty_cycle 0
	volume_envelope 7, 2
	octave 2
	note B_, 1
	duty_cycle 2
	volume_envelope 3, 4
	octave 4
	note E_, 1
	note A_, 1
	note E_, 1
	duty_cycle 0
	volume_envelope 7, 2
	octave 2
	note B_, 1
	rest 1
	note B_, 1
	rest 1
	volume_envelope 5, 2
	note B_, 1
	rest 3
	volume_envelope 7, 2
	note B_, 1
	rest 1
	duty_cycle 2
	sound_call .phrase2
	note F#, 2
	volume_envelope 5, 4
	note E_, 2
	volume_envelope 7, 4
	note C_, 2
	octave 3
	note A_, 2
	sound_call .phrase2
	note F#, 2
	note E_, 2
	note D_, 2
	note C_, 2
	rest 2
	duty_cycle 0
	volume_envelope 7, 2
	octave 3
	note E_, 1
	rest 3
	note E_, 1
	rest 3
	note E_, 1
	rest 3
	note E_, 1
	rest 3
	note D_, 1
	rest 3
	note D_, 1
	rest 3
	note D_, 1
	rest 3
	note D_, 1
	rest 3
	note E_, 1
	rest 3
	note E_, 1
	rest 3
	note E_, 1
	rest 3
	note E_, 1
	rest 2
	duty_cycle 2
	volume_envelope 3, 4
	octave 4
	note E_, 1
	duty_cycle 0
	volume_envelope 7, 2
	octave 3
	note E_, 1
	duty_cycle 2
	volume_envelope 3, 4
	octave 4
	note E_, 1
	note A_, 1
	pitch_slide 1, 4, D_
	note E_, 1
	duty_cycle 0
	volume_envelope 7, 2
	octave 3
	note E_, 1
	rest 3
	note E_, 1
	rest 3
	note E_, 1
	rest 2
	duty_cycle 1
	volume_envelope 7, 3
	note C_, 1
	rest 2
	note E_, 3
	rest 1
	note D_, 3
	volume_envelope 5, 3
	note D_, 3
	volume_envelope 7, 3
	note D_, 1
	rest 1
	note D_, 3
	rest 1
	note D_, 3
	rest 1
	note D_, 3
	rest 16
	rest 5
	volume_envelope 7, 4
	note C_, 4
	note D_, 4
	octave 2
	note B_, 4
	note B_, 4
	sound_call .phrase3
	sound_jump .loop

.phrase1:
	note C_, 1
	rest 3
	volume_envelope 7, 2
	note C_, 1
	rest 3
	note E_, 1
	rest 3
	note E_, 1
	rest 1
	note E_, 1
	rest 1
	volume_envelope 5, 2
	note C_, 1
	rest 3
	volume_envelope 7, 2
	note C_, 1
	sound_ret

.phrase2:
	volume_envelope 7, 7
	octave 4
	note A_, 4
	volume_envelope 7, 4
	note E_, 2
	note A_, 2
	volume_envelope 7, 7
	note G#, 4
	volume_envelope 7, 4
	note E_, 2
	note G#, 2
	volume_envelope 7, 7
	note G_, 4
	volume_envelope 7, 4
	note E_, 2
	note G_, 2
	sound_ret

.phrase3:
	rest 16
	duty_cycle 2
	volume_envelope 3, 4
	octave 4
	note A_, 1
	pitch_slide 1, 4, D_
	note E_, 9
	rest 6
	sound_ret

.phrase4:
	volume_envelope 5, 2
	note C_, 1
	rest 3
	volume_envelope 7, 2
	note C_, 1
	rest 3
	sound_ret

Music_SnapValley_Ch3:
	note_type 12, 1, 3
	octave 2
	pitch_slide 1, 2, E_
	sound_call .phrase1
	sound_call .phrase4
	rest 1
.loop:
	note_type 12, 1, 3
	octave 2
	pitch_slide 1, 2, E_
	sound_call .phrase1
	sound_call .phrase4
	rest 1
	volume_envelope 1, 3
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
	volume_envelope 2, 3
	octave 3
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	volume_envelope 1, 3
	octave 2
	pitch_slide 1, 2, E_
	note G_, 1
	rest 1
	volume_envelope 2, 3
	octave 3
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	volume_envelope 1, 3
	octave 2
	pitch_slide 1, 2, E_
	note G_, 1
	rest 1
	volume_envelope 2, 3
	octave 3
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	volume_envelope 1, 3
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
	volume_envelope 2, 3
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
	drum_note 3, 8
	drum_note 3, 8
	drum_note 3, 8
	drum_note 3, 8
.loop:
.repeat1:
	drum_note 3, 2
	drum_note 5, 4
	drum_note 5, 2
	drum_note 3, 2
	drum_note 5, 4
	drum_note 5, 2
	sound_loop 2, .repeat1
	sound_call .phrase2
	sound_call .phrase1
	drum_note 3, 2
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 3, 2
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 3, 1
	drum_note 5, 1
	sound_call .phrase1
	drum_note 3, 2
	sound_call .phrase2
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 3, 2
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 5, 2
	sound_call .phrase3
	drum_note 1, 4
	sound_call .phrase3
	drum_note 1, 4
	sound_call .phrase2
	sound_jump .loop

.phrase1:
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 3, 2
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 3, 2
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 3, 2
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 3, 1
	drum_note 5, 1
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 3, 2
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 3, 2
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 3, 2
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 3, 2
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 3, 2
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	sound_ret

.phrase2:
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 3, 2
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 3, 2
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 3, 2
	drum_note 12, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 3, 2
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
