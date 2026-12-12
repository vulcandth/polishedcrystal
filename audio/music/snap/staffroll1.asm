; Pokémon Snap — Staff Roll 1
; Music by Ikuko Mimori

Music_SnapStaffRoll1:
	channel_count 4
	channel 1, Music_SnapStaffRoll1_Ch1
	channel 2, Music_SnapStaffRoll1_Ch2
	channel 3, Music_SnapStaffRoll1_Ch3
	channel 4, Music_SnapStaffRoll1_Ch4

Music_SnapStaffRoll1_Ch1:
	tempo 174
	volume 7, 7
	vibrato 14, 1, 4
	note_type 4, 8, 3
	rest 16
	rest 16
	rest 1
	duty_cycle 2
	volume_envelope 6, 2
	octave 3
	note G_, 2
	rest 1
	note G_, 2
	rest 16
	rest 16
	rest 5
	note G_, 2
	rest 7
	octave 4
	note G_, 2
	rest 16
	rest 16
	rest 11
	note G_, 2
	rest 1
	note G_, 2
	rest 1
	note G_, 2
	rest 1
	note G_, 2
	rest 16
	rest 16
	rest 8
	duty_cycle 1
	volume_envelope 7, 2
	octave 3
	sound_call .phrase1
	note_type 4, 7, 4
	rest 3
	duty_cycle 2
	sound_call .phrase2
	note D_, 12
	note F_, 12
	sound_call .phrase3
	note_type 4, 7, 4
	sound_call .phrase4
	rest 4
	note A#, 2
	rest 1
	note A#, 2
	rest 10
	sound_call .phrase1
	note_type 4, 7, 4
	rest 3
	duty_cycle 2
	sound_call .phrase2
	note D_, 12
	note F_, 12
	sound_call .phrase3
	note_type 4, 7, 4
	sound_call .phrase4
	rest 4
	note A#, 2
	rest 1
	note A#, 2
	rest 16
	rest 6
	sound_call .phrase5
	note A#, 2
	rest 16
	rest 6
	duty_cycle 2
	volume_envelope 6, 2
	octave 4
	sound_call .phrase5
	volume_envelope 6, 4
	note A#, 7
	rest 16
	rest 1
	sound_ret

.phrase1:
	note A_, 3
	note A#, 3
	note B_, 3
	octave 4
	note C_, 3
	duty_cycle 2
	volume_envelope 7, 4
	note E_, 8
	rest 1
	note D_, 8
	rest 1
	duty_cycle 1
	note C_, 11
	rest 1
	octave 3
	note A_, 12
	volume_envelope 7, 2
	octave 4
	note C_, 6
	duty_cycle 2
	volume_envelope 7, 4
	note E_, 8
	rest 1
	note G_, 8
	rest 1
	duty_cycle 1
	note_type 8, 7, 4
	note C_, 11
	note_type 4, 7, 4
	rest 2
	duty_cycle 2
	volume_envelope 7, 2
	note D_, 6
	note D#, 6
	note D_, 3
	duty_cycle 1
	note C_, 2
	rest 4
	octave 3
	note A#, 2
	rest 4
	volume_envelope 7, 4
	note A_, 8
	rest 1
	volume_envelope 7, 2
	octave 4
	note C_, 6
	duty_cycle 2
	note D#, 6
	note G_, 6
	note_type 12, 7, 4
	note F_, 11
	note_type 4, 7, 4
	rest 15
	volume_envelope 7, 2
	note D#, 6
	note D_, 3
	note D#, 2
	rest 4
	note G_, 2
	rest 4
	duty_cycle 1
	note_type 8, 7, 4
	note C_, 9
	sound_ret

.phrase2:
	volume_envelope 7, 2
	note D#, 6
	note D_, 6
	note C#, 3
	note D_, 2
	rest 4
	note F_, 2
	rest 4
	duty_cycle 1
	volume_envelope 7, 4
	octave 3
	note A#, 16
	note A#, 3
	rest 2
	duty_cycle 2
	volume_envelope 7, 2
	octave 4
	note D_, 6
	duty_cycle 1
	volume_envelope 7, 4
	note C_, 9
	octave 3
	note G_, 9
	note A#, 9
	note G_, 9
	volume_envelope 7, 2
	note A_, 2
	rest 4
	note A#, 2
	rest 4
	volume_envelope 7, 4
	note B_, 9
	octave 4
	note C_, 9
	duty_cycle 2
	note_type 12, 7, 4
	note F_, 9
	note_type 4, 7, 4
	rest 3
	volume_envelope 6, 6
	note C_, 16
	note C_, 7
	rest 1
	note_type 8, 6, 6
	note C_, 12
	note_type 4, 6, 6
	note D_, 6
	note D_, 2
	rest 1
	note D_, 2
	rest 4
	note D_, 2
	rest 4
	octave 3
	note_type 8, 6, 6
	note A#, 9
	note_type 4, 6, 6
	rest 16
	rest 16
	rest 16
	rest 9
	duty_cycle 1
	volume_envelope 7, 4
	note C_, 12
	sound_ret

.phrase3:
	note A_, 12
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 10
	duty_cycle 2
	volume_envelope 7, 2
	octave 4
	note D#, 6
	note D_, 6
	duty_cycle 1
	octave 3
	note A#, 3
	note G_, 2
	rest 4
	note A#, 2
	rest 4
	duty_cycle 2
	volume_envelope 7, 4
	octave 4
	note D_, 16
	note D_, 3
	rest 2
	volume_envelope 7, 2
	note D#, 6
	note D_, 6
	duty_cycle 1
	octave 3
	note A#, 3
	note G_, 2
	rest 4
	note A#, 6
	note_type 8, 7, 4
	note F_, 9
	note_type 4, 7, 4
	rest 3
	volume_envelope 7, 2
	note G_, 6
	duty_cycle 2
	octave 4
	note D_, 6
	duty_cycle 1
	octave 3
	note A#, 3
	note G_, 2
	rest 4
	note A#, 2
	rest 4
	duty_cycle 2
	volume_envelope 7, 4
	octave 4
	note D_, 15
	note F_, 9
	duty_cycle 1
	note_type 20, 7, 4
	note C_, 7
	sound_ret

.phrase4:
	rest 4
	duty_cycle 2
	volume_envelope 6, 6
	note C_, 6
	volume_envelope 7, 2
	note D#, 6
	note D_, 6
	duty_cycle 1
	octave 3
	note A#, 3
	note G_, 2
	rest 4
	note A#, 2
	rest 4
	duty_cycle 2
	volume_envelope 7, 4
	octave 4
	note D_, 16
	note D_, 3
	rest 2
	volume_envelope 7, 2
	note D#, 6
	note D_, 6
	duty_cycle 1
	octave 3
	note A#, 3
	note G_, 2
	rest 4
	note A#, 6
	note_type 8, 7, 4
	note F_, 9
	note_type 4, 7, 4
	rest 3
	volume_envelope 7, 2
	note G_, 6
	note F_, 3
	note E_, 3
	note F_, 3
	note G_, 3
	note A_, 3
	note G_, 3
	note A_, 3
	note A#, 3
	octave 4
	note C_, 3
	octave 3
	note B_, 3
	octave 4
	note C_, 3
	duty_cycle 2
	note D_, 3
	note D#, 3
	note F_, 3
	note G_, 3
	volume_envelope 6, 2
	note A_, 3
	duty_cycle 1
	volume_envelope 7, 2
	octave 3
	note A#, 2
	rest 4
	note A#, 2
	rest 7
	note A#, 2
	sound_ret

.phrase5:
	note A#, 2
	rest 4
	note A#, 2
	rest 7
	note A#, 2
	rest 4
	note A#, 2
	rest 1
	sound_ret

Music_SnapStaffRoll1_Ch2:
	note_type 4, 8, 3
	rest 16
	rest 16
	rest 1
	duty_cycle 2
	volume_envelope 4, 2
	octave 3
	note A_, 2
	rest 1
	note A_, 2
	rest 16
	rest 16
	rest 5
	note A_, 2
	rest 7
	octave 4
	note A_, 2
	rest 16
	rest 16
	rest 11
	note A_, 2
	rest 1
	note A_, 2
	rest 1
	note A_, 2
	rest 1
	note A_, 2
	rest 7
	volume_envelope 5, 4
	octave 3
	note A_, 7
	rest 2
	octave 4
	note C_, 7
	rest 2
	octave 3
	note A_, 12
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 13
	sound_call .phrase1
	rest 1
	volume_envelope 5, 2
	sound_call .phrase2
	sound_call .phrase3
	sound_call .phrase4
	rest 1
	note F_, 2
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 4
	sound_call .phrase1
	rest 1
	volume_envelope 5, 2
	sound_call .phrase2
	sound_call .phrase3
	sound_call .phrase4
	rest 1
	note F_, 2
	rest 16
	rest 6
	sound_call .phrase5
	note F_, 2
	rest 16
	rest 6
	octave 4
	sound_call .phrase5
	volume_envelope 5, 4
	note F_, 7
	rest 16
	rest 1
	sound_ret

.phrase1:
	volume_envelope 4, 2
	octave 2
	note G_, 3
	note G#, 3
	note A_, 4
	octave 3
	note C_, 5
	note D_, 3
	note_type 8, 4, 4
	note D#, 11
	note_type 4, 4, 4
	rest 2
	note F_, 12
	note G_, 12
	note F_, 12
	volume_envelope 5, 4
	note G_, 12
	note G#, 12
	note A_, 12
	note A#, 16
	note A#, 7
	rest 1
	note_type 8, 5, 4
	note G_, 9
	note_type 4, 5, 2
	note A#, 6
	volume_envelope 5, 4
	note A_, 8
	rest 1
	volume_envelope 5, 2
	note A_, 2
	rest 4
	octave 4
	note C_, 2
	rest 4
	octave 3
	note_type 12, 5, 4
	note F_, 7
	note_type 4, 5, 4
	rest 6
	octave 2
	note_type 12, 4, 4
	note G_, 11
	note_type 4, 4, 4
	rest 15
	volume_envelope 5, 4
	octave 3
	note F_, 8
	rest 1
	note F_, 8
	rest 1
	note_type 8, 5, 4
	note A_, 13
	note_type 4, 5, 4
	rest 1
	volume_envelope 4, 2
	note C#, 3
	volume_envelope 5, 4
	octave 4
	note G_, 16
	note G_, 7
	rest 1
	note F#, 16
	note F#, 7
	sound_ret

.phrase2:
	note F_, 6
	note F_, 2
	rest 1
	note F_, 2
	rest 4
	note G_, 2
	rest 4
	note_type 8, 5, 4
	note D_, 9
	note_type 4, 5, 4
	rest 9
	note C_, 8
	rest 1
	note D_, 8
	rest 1
	note D#, 8
	rest 1
	note D_, 8
	rest 1
	volume_envelope 5, 2
	note D#, 2
	rest 4
	note G_, 2
	rest 4
	note_type 12, 5, 4
	note F_, 12
	note_type 4, 5, 4
	note C_, 12
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 10
	volume_envelope 5, 2
	note C_, 6
	octave 3
	note A#, 6
	note G_, 3
	note D_, 2
	rest 4
	note G_, 2
	rest 4
	volume_envelope 5, 4
	note A#, 16
	note A#, 3
	rest 2
	volume_envelope 5, 2
	octave 4
	note C_, 6
	octave 3
	note A#, 6
	note G_, 3
	note D#, 2
	rest 1
	volume_envelope 4, 2
	octave 2
	note A_, 3
	sound_ret

.phrase3:
	volume_envelope 5, 2
	octave 3
	note G_, 6
	note_type 8, 5, 4
	note D_, 9
	note_type 4, 5, 4
	rest 3
	volume_envelope 5, 2
	note D#, 6
	note G_, 6
	note D#, 3
	note C_, 2
	rest 4
	note D#, 2
	rest 4
	volume_envelope 5, 4
	note G_, 15
	note F_, 9
	note_type 20, 5, 4
	note C_, 7
	note_type 4, 5, 4
	rest 10
	volume_envelope 5, 2
	octave 4
	note G_, 6
	note F_, 6
	note D_, 3
	octave 3
	note A#, 2
	rest 4
	octave 4
	note D_, 2
	rest 4
	volume_envelope 5, 4
	note F_, 16
	note F_, 3
	rest 2
	volume_envelope 5, 2
	note G_, 6
	note F_, 6
	note D_, 3
	octave 3
	note A#, 2
	rest 4
	octave 4
	note D_, 6
	octave 3
	note_type 8, 5, 4
	note A_, 9
	note_type 4, 5, 4
	rest 3
	volume_envelope 5, 2
	note A#, 6
	note C_, 3
	octave 2
	note B_, 3
	octave 3
	note C_, 3
	note D_, 3
	note D#, 3
	note D_, 3
	note D#, 3
	note F_, 3
	note G_, 3
	sound_ret

.phrase4:
	note F_, 3
	note G_, 3
	note A_, 3
	note A#, 3
	octave 4
	note C_, 3
	note D_, 3
	note D#, 3
	octave 3
	note F_, 2
	rest 4
	note F_, 2
	rest 7
	note F_, 2
	rest 4
	note F_, 2
	sound_ret

.phrase5:
	note F_, 2
	rest 4
	note F_, 2
	rest 7
	note F_, 2
	rest 4
	note F_, 2
	rest 1
	sound_ret

Music_SnapStaffRoll1_Ch3:
	note_type 4, 1, 13
	octave 2
	sound_call .phrase5
	rest 16
	rest 2
	octave 2
	note F_, 6
	octave 3
	note C_, 3
	note D#, 6
	octave 2
	note A_, 6
	note F_, 9
	rest 16
	rest 2
	sound_call .phrase5
	rest 16
	rest 5
	octave 2
	note F_, 9
	note D#, 6
	note C#, 6
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 6
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
	sound_call .phrase4
	note A#, 9
	note A#, 6
	note A#, 3
	note A#, 9
	rest 15
	octave 2
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
	sound_call .phrase4
.repeat1:
	note A#, 9
	note A#, 6
	note A#, 3
	note A#, 9
	rest 15
	note A#, 6
	sound_loop 2, .repeat1
	note A#, 9
	note A#, 6
	note A#, 3
	note A#, 9
	rest 15
	sound_ret

.phrase1:
	note F_, 9
	note C_, 3
	note C_, 9
	note F_, 6
	note F_, 6
	note C_, 3
	note C_, 6
	note E_, 6
	note F_, 9
	note C_, 3
	note C_, 9
	note F_, 6
	note F_, 6
	note C_, 3
	note C_, 6
	note C#, 6
	note D_, 9
	note A_, 3
	note A_, 9
	note D_, 6
	note D_, 6
	note A_, 3
	note A_, 6
	note D_, 6
	octave 1
	note A#, 9
	octave 2
	note F_, 3
	note F_, 9
	octave 1
	note A#, 6
	note A#, 6
	octave 2
	note F_, 3
	note F_, 6
	octave 1
	note A#, 6
	octave 2
	note C_, 9
	note G_, 3
	note G_, 9
	note C_, 6
	note C_, 6
	note G_, 3
	note G_, 6
	note C_, 6
	octave 1
	note A#, 9
	octave 2
	note F_, 3
	note F_, 9
	octave 1
	note A#, 6
	note A#, 6
	octave 2
	note F_, 3
	note F_, 6
	octave 1
	note A#, 6
	octave 2
	note C_, 9
	note G_, 3
	note G_, 9
	note C_, 6
	sound_ret

.phrase2:
	note C_, 6
	note G_, 3
	note G_, 6
	note C_, 6
	note F_, 9
	note C_, 3
	note C_, 9
	note F_, 6
	note F_, 6
	note C_, 3
	note C_, 6
	note F_, 6
	note C_, 9
	note G_, 3
	note G_, 9
	note C_, 6
	note C_, 6
	note F#, 3
	note F#, 6
	note C_, 6
	octave 1
	note A#, 9
	octave 2
	note F_, 3
	note F_, 9
	octave 1
	note A#, 6
	note A#, 6
	octave 2
	note F_, 3
	note F_, 6
	octave 1
	note A#, 6
	octave 2
	note C_, 9
	note G_, 3
	note G_, 9
	note C_, 6
	note G_, 6
	note C_, 3
	note C_, 6
	note G_, 6
	note F_, 9
	note C_, 3
	note C_, 9
	note F_, 6
	note F_, 6
	note D#, 3
	note D_, 6
	note C_, 9
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 1
	pitch_slide 1, 2, D_
	note C_, 10
	sound_ret

.phrase3:
	rest 2
	note D#, 9
	octave 1
	note A#, 3
	note A#, 9
	octave 2
	note D#, 6
	note D#, 6
	octave 1
	note A#, 3
	note A#, 6
	octave 2
	note D#, 6
	note D_, 9
	octave 1
	note A#, 3
	note A#, 9
	octave 2
	note D_, 6
	note D_, 6
	octave 1
	note A#, 3
	note A#, 6
	octave 2
	note D_, 6
	note D#, 9
	octave 1
	note A#, 3
	note A#, 9
	octave 2
	note D#, 6
	note D#, 6
	octave 1
	note A#, 3
	note A#, 6
	octave 2
	note D#, 6
	note C_, 9
	note F_, 3
	note F_, 9
	note C_, 6
	note C_, 6
	note F_, 3
	note F_, 6
	note C_, 3
	note D_, 3
	note D#, 9
	octave 1
	note A#, 3
	note A#, 9
	octave 2
	note D#, 6
	note D#, 6
	octave 1
	note A#, 3
	note A#, 6
	octave 2
	note D#, 6
	note D_, 9
	octave 1
	note A#, 3
	note A#, 9
	octave 2
	note D_, 6
	sound_ret

.phrase4:
	note D_, 6
	octave 1
	note A#, 3
	note A#, 6
	octave 2
	note D_, 6
	note F_, 9
	note C_, 3
	note C_, 9
	note F_, 6
	note F_, 6
	note C_, 3
	note C_, 6
	note F_, 6
	octave 1
	note A#, 6
	sound_ret

.phrase5:
	note F_, 6
	octave 3
	note C_, 3
	note D#, 6
	octave 2
	note A_, 6
	octave 3
	note C_, 9
	sound_ret

Music_SnapStaffRoll1_Ch4:
	toggle_noise 7
	drum_speed 4
	rest 16
	rest 16
	rest 10
	drum_note 8, 16
	rest 16
	rest 16
	drum_note 9, 16
	rest 16
	rest 16
	drum_note 8, 16
	rest 16
	rest 10
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
	sound_call .phrase4
	drum_note 1, 3
	drum_note 12, 12
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
	sound_call .phrase4
	drum_note 1, 3
	drum_note 12, 12
	drum_note 8, 6
	drum_note 8, 6
	drum_note 1, 6
	drum_note 1, 9
	drum_note 1, 6
	drum_note 1, 3
	drum_note 12, 6
	drum_note 8, 16
	rest 2
	drum_note 1, 6
	drum_note 1, 9
	drum_note 1, 6
	drum_note 1, 3
	drum_note 12, 12
	drum_note 9, 12
	sound_ret

.phrase1:
	drum_note 9, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 3
	drum_note 7, 3
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	sound_ret

.phrase2:
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 8, 6
	drum_note 8, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 7, 3
	drum_note 7, 3
	drum_note 9, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 8, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 8, 6
	drum_note 9, 6
	drum_note 4, 6
	sound_ret

.phrase3:
	drum_note 12, 6
	drum_note 4, 6
	drum_note 8, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 8, 6
	drum_note 9, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 8, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 8, 6
	drum_note 8, 6
	drum_note 8, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 12, 12
	drum_note 8, 6
	drum_note 9, 3
	drum_note 7, 3
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 6
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 6
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 6
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 8, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 6
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 3
	sound_ret

.phrase4:
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 6
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 6
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 8, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 6
	drum_note 1, 6
	drum_note 1, 9
	drum_note 1, 6
	sound_ret
