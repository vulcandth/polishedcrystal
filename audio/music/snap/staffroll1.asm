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
	vibrato 10, 2, 4
	note_type 4, 8, 3
	rest 16
	rest 16
	rest 1
	duty_cycle 1
	volume_envelope 10, 3
	octave 4
	note G_, 2
	rest 1
	note G_, 2
	rest 16
	rest 16
	rest 5
	note G_, 2
	rest 7
	volume_envelope 9, 3
	octave 5
	note G_, 2
	rest 16
	rest 16
	rest 11
	volume_envelope 7, 3
	note G_, 2
	rest 1
	volume_envelope 9, 3
	note G_, 2
	rest 1
	note G_, 2
	rest 1
	note G_, 2
	rest 16
	rest 16
	rest 8
	volume_envelope 10, 4
	octave 3
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
	sound_call .phrase4
	sound_call .phrase5
	note A#, 2
	rest 1
	note A#, 2
	rest 10
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
	sound_call .phrase4
	sound_call .phrase5
	note A#, 2
	rest 1
	note A#, 2
	rest 16
	rest 6
	sound_call .phrase6
	note A#, 2
	rest 16
	rest 6
	volume_envelope 10, 2
	octave 4
	sound_call .phrase6
	note A#, 4
	rest 16
	rest 4
	sound_ret

.phrase1:
	note A_, 3
	note A#, 3
	volume_envelope 11, 4
	note B_, 3
	octave 4
	note C_, 3
	note E_, 8
	rest 1
	note D_, 8
	rest 1
	note C_, 11
	rest 1
	volume_envelope 10, 4
	octave 3
	note A_, 12
	octave 4
	note C_, 6
	volume_envelope 11, 4
	note E_, 8
	rest 1
	volume_envelope 10, 4
	note G_, 8
	rest 1
	note_type 8, 11, 4
	note C_, 11
	note_type 4, 11, 4
	rest 2
	volume_envelope 10, 4
	note D_, 6
	note D#, 6
	note D_, 3
	note C_, 2
	rest 4
	octave 3
	note A#, 2
	rest 4
	note A_, 8
	rest 1
	volume_envelope 11, 4
	octave 4
	note C_, 6
	volume_envelope 10, 4
	note D#, 6
	note G_, 6
	note_type 12, 10, 4
	note F_, 11
	note_type 4, 10, 4
	rest 15
	note D#, 6
	note D_, 3
	note D#, 2
	rest 4
	note G_, 2
	rest 4
	note_type 8, 10, 4
	note C_, 9
	note_type 4, 10, 4
	rest 3
	note D#, 6
	note D_, 6
	note C#, 3
	note D_, 2
	rest 4
	note F_, 2
	sound_ret

.phrase2:
	rest 4
	octave 3
	note A#, 16
	note A#, 3
	rest 2
	octave 4
	note D_, 6
	note C_, 9
	octave 3
	note G_, 9
	note A#, 9
	note G_, 9
	note A_, 2
	rest 4
	note A#, 2
	rest 4
	note B_, 9
	octave 4
	note C_, 9
	note_type 12, 10, 4
	note F_, 9
	note_type 4, 10, 4
	rest 3
	duty_cycle 2
	volume_envelope 9, 6
	note C_, 16
	note C_, 7
	rest 1
	note_type 8, 9, 6
	note C_, 12
	note_type 4, 9, 6
	note D_, 5
	rest 1
	note D_, 2
	rest 1
	note D_, 2
	rest 4
	note D_, 2
	rest 4
	octave 3
	note_type 8, 9, 6
	note A#, 9
	note_type 4, 9, 6
	rest 16
	rest 16
	rest 16
	rest 9
	duty_cycle 1
	volume_envelope 10, 4
	note C_, 12
	note D_, 12
	note F_, 12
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
	sound_ret

.phrase3:
	rest 10
	octave 4
	note D#, 6
	note D_, 6
	octave 3
	note A#, 3
	note G_, 2
	rest 4
	note A#, 2
	rest 4
	octave 4
	note D_, 16
	note D_, 3
	rest 2
	note D#, 6
	note D_, 6
	octave 3
	note A#, 3
	note G_, 2
	rest 4
	note A#, 3
	rest 3
	note_type 8, 10, 4
	note F_, 9
	note_type 4, 10, 4
	rest 3
	note G_, 4
	rest 2
	octave 4
	note D_, 6
	octave 3
	note A#, 3
	note G_, 2
	rest 4
	note A#, 2
	rest 4
	octave 4
	note D_, 15
	note F_, 9
	note_type 20, 10, 4
	note C_, 7
	note_type 4, 10, 4
	rest 4
	duty_cycle 2
	volume_envelope 9, 6
	note C_, 6
	duty_cycle 1
	volume_envelope 10, 4
	note D#, 6
	note D_, 6
	octave 3
	note A#, 3
	note G_, 2
	rest 4
	note A#, 2
	rest 4
	octave 4
	note D_, 16
	note D_, 3
	rest 2
	note D#, 6
	note D_, 6
	octave 3
	note A#, 3
	sound_ret

.phrase4:
	note G_, 2
	rest 4
	note A#, 3
	rest 3
	note_type 8, 10, 4
	note F_, 9
	note_type 4, 10, 4
	rest 3
	note G_, 4
	rest 2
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
	sound_ret

.phrase5:
	note D_, 3
	note D#, 3
	note F_, 3
	note G_, 3
	note A_, 3
	octave 3
	note A#, 2
	rest 4
	note A#, 2
	rest 7
	note A#, 2
	rest 4
	sound_ret

.phrase6:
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
	vibrato 10, 2, 4
	note_type 4, 8, 3
	rest 16
	rest 16
	rest 1
	duty_cycle 1
	volume_envelope 7, 3
	octave 4
	note A_, 2
	rest 1
	note A_, 2
	rest 16
	rest 16
	rest 5
	note A_, 2
	rest 7
	volume_envelope 6, 3
	octave 5
	note A_, 2
	rest 16
	rest 16
	rest 11
	volume_envelope 4, 3
	note A_, 2
	rest 1
	volume_envelope 6, 3
	note A_, 2
	rest 1
	note A_, 2
	rest 1
	note A_, 2
	rest 7
	duty_cycle 0
	volume_envelope 8, 4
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
	duty_cycle 1
	sound_call .phrase1
	sound_call .phrase2
	note D#, 2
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
	duty_cycle 1
	sound_call .phrase1
	sound_call .phrase2
	note D#, 2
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
	note F_, 4
	rest 16
	rest 4
	sound_ret

.phrase1:
	volume_envelope 7, 3
	note G_, 3
	note G#, 3
	note A_, 4
	octave 4
	note C_, 5
	note D_, 3
	note_type 8, 7, 4
	note D#, 11
	note_type 4, 7, 4
	rest 2
	note F_, 12
	note G_, 12
	note F_, 12
	duty_cycle 0
	octave 3
	note G_, 12
	note G#, 12
	note A_, 12
	note A#, 16
	note A#, 7
	rest 1
	note_type 8, 7, 4
	note G_, 9
	note_type 4, 7, 2
	note A#, 5
	rest 1
	volume_envelope 7, 4
	note A_, 8
	rest 1
	volume_envelope 7, 2
	note A_, 2
	rest 4
	octave 4
	note C_, 2
	rest 4
	octave 3
	note_type 12, 7, 4
	note F_, 7
	note_type 4, 7, 4
	rest 6
	duty_cycle 1
	note_type 12, 7, 4
	note G_, 11
	note_type 4, 7, 4
	rest 15
	duty_cycle 0
	note F_, 8
	rest 1
	note F_, 8
	rest 1
	note_type 8, 7, 4
	note A_, 13
	note_type 4, 7, 4
	rest 1
	duty_cycle 1
	volume_envelope 7, 3
	octave 4
	note C#, 3
	duty_cycle 0
	volume_envelope 7, 4
	note G_, 16
	note G_, 7
	rest 1
	sound_ret

.phrase2:
	note F#, 16
	note F#, 7
	rest 1
	volume_envelope 7, 2
	note F_, 5
	rest 1
	note F_, 2
	rest 1
	note F_, 2
	rest 4
	note G_, 2
	rest 4
	note_type 8, 7, 4
	note D_, 9
	note_type 4, 7, 4
	rest 9
	note C_, 8
	rest 1
	note D_, 8
	rest 1
	note D#, 8
	rest 1
	note D_, 8
	rest 1
	volume_envelope 7, 2
	note D#, 2
	rest 4
	note G_, 2
	rest 4
	note_type 12, 7, 4
	note F_, 12
	note_type 4, 7, 4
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
	volume_envelope 7, 2
	note C_, 6
	octave 3
	note A#, 6
	note G_, 3
	note D_, 2
	rest 4
	note G_, 2
	rest 4
	volume_envelope 7, 4
	note A#, 16
	note A#, 3
	rest 2
	volume_envelope 7, 2
	octave 4
	note C_, 6
	octave 3
	note A#, 6
	note G_, 3
	sound_ret

.phrase3:
	rest 1
	duty_cycle 1
	volume_envelope 7, 3
	note A_, 3
	duty_cycle 0
	volume_envelope 7, 2
	note G_, 3
	rest 3
	note_type 8, 7, 4
	note D_, 9
	note_type 4, 7, 4
	rest 3
	volume_envelope 7, 2
	note D#, 4
	rest 2
	note G_, 6
	note D#, 3
	note C_, 2
	rest 4
	note D#, 2
	rest 4
	volume_envelope 7, 4
	note G_, 15
	note F_, 9
	note_type 20, 7, 4
	note C_, 7
	note_type 4, 7, 4
	rest 10
	volume_envelope 7, 2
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
	volume_envelope 7, 4
	note F_, 16
	note F_, 3
	rest 2
	volume_envelope 7, 2
	note G_, 6
	note F_, 6
	note D_, 3
	octave 3
	note A#, 2
	rest 4
	octave 4
	note D_, 3
	rest 3
	octave 3
	note_type 8, 7, 4
	note A_, 9
	note_type 4, 7, 4
	rest 3
	volume_envelope 7, 2
	note A#, 4
	rest 2
	note C_, 3
	octave 2
	note B_, 3
	sound_ret

.phrase4:
	octave 3
	note C_, 3
	note D_, 3
	note D#, 3
	note D_, 3
	note D#, 3
	note F_, 3
	note G_, 3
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
	note_type 4, 1, 0
	octave 2
	sound_call .phrase7
	octave 3
	note C_, 2
	rest 16
	rest 9
	octave 2
	sound_call .phrase7
	note F_, 2
	rest 16
	rest 9
	sound_call .phrase7
	octave 3
	note C_, 2
	rest 16
	rest 12
	octave 2
	note F_, 8
	rest 1
	note D#, 2
	rest 4
	note C#, 2
	rest 4
	note_type 8, 1, 0
	note C_, 9
	note_type 4, 1, 0
	rest 6
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
	sound_call .phrase4
	sound_call .phrase5
	sound_call .phrase6
	rest 4
	note A#, 2
	rest 1
	note A#, 2
	rest 16
	rest 6
	octave 2
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
	sound_call .phrase4
	sound_call .phrase5
	sound_call .phrase6
	rest 4
	note A#, 2
	rest 1
	note A#, 2
	rest 16
	rest 6
	sound_call .phrase8
	note A#, 3
	rest 16
	rest 5
	sound_call .phrase8
	note A#, 4
	rest 16
	rest 4
	sound_ret

.phrase1:
	note F_, 8
	rest 1
	note C_, 2
	rest 1
	note C_, 8
	rest 1
	note F_, 3
	rest 3
	note F_, 6
	note C_, 2
	rest 1
	note C_, 5
	rest 1
	note E_, 5
	rest 1
	note F_, 8
	rest 1
	note C_, 2
	rest 1
	note C_, 8
	rest 1
	note F_, 3
	rest 3
	note F_, 6
	note C_, 2
	rest 1
	note C_, 5
	rest 1
	note C#, 5
	rest 1
	note D_, 8
	rest 1
	note A_, 2
	rest 1
	note A_, 8
	rest 1
	note D_, 4
	rest 2
	note D_, 4
	rest 2
	note A_, 2
	rest 1
	note A_, 6
	note D_, 4
	rest 2
	octave 1
	note A#, 8
	rest 1
	octave 2
	note F_, 2
	rest 1
	note F_, 8
	rest 1
	octave 1
	note A#, 3
	rest 3
	note A#, 6
	octave 2
	note F_, 2
	rest 1
	note F_, 5
	rest 1
	octave 1
	note A#, 5
	sound_ret

.phrase2:
	rest 1
	octave 2
	note C_, 8
	rest 1
	note G_, 2
	rest 1
	note G_, 8
	rest 1
	note C_, 3
	rest 3
	note C_, 6
	note G_, 2
	rest 1
	note G_, 5
	rest 1
	note C_, 5
	rest 1
	octave 1
	note A#, 8
	rest 1
	octave 2
	note F_, 2
	rest 1
	note F_, 8
	rest 1
	octave 1
	note A#, 3
	rest 3
	note A#, 6
	octave 2
	note F_, 2
	rest 1
	note F_, 5
	rest 1
	octave 1
	note A#, 5
	rest 1
	octave 2
	note C_, 8
	rest 1
	note G_, 2
	rest 1
	note G_, 8
	rest 1
	note C_, 4
	rest 2
	note C_, 4
	rest 2
	note G_, 2
	rest 1
	note G_, 6
	note C_, 4
	rest 2
	note F_, 8
	rest 1
	note C_, 2
	rest 1
	note C_, 8
	rest 1
	note F_, 4
	rest 2
	note F_, 4
	rest 2
	note C_, 2
	sound_ret

.phrase3:
	rest 1
	note C_, 6
	note F_, 4
	rest 2
	note C_, 8
	rest 1
	note G_, 2
	rest 1
	note G_, 8
	rest 1
	note C_, 4
	rest 2
	note C_, 4
	rest 2
	note F#, 2
	rest 1
	note F#, 6
	note C_, 4
	rest 2
	octave 1
	note A#, 8
	rest 1
	octave 2
	note F_, 2
	rest 1
	note F_, 8
	rest 1
	octave 1
	note A#, 4
	rest 2
	note A#, 4
	rest 2
	octave 2
	note F_, 2
	rest 1
	note F_, 6
	octave 1
	note A#, 4
	rest 2
	octave 2
	note C_, 8
	rest 1
	note G_, 2
	rest 1
	note G_, 8
	rest 1
	note C_, 4
	rest 2
	note G_, 4
	rest 2
	note C_, 2
	rest 1
	note C_, 6
	note G_, 4
	rest 2
	note F_, 8
	rest 1
	note C_, 2
	rest 1
	note C_, 8
	rest 1
	note F_, 4
	rest 2
	note F_, 4
	sound_ret

.phrase4:
	rest 2
	note D#, 2
	rest 1
	note D_, 6
	note C_, 4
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
	rest 6
	pitch_slide 1, 2, D_
	note C_, 10
	rest 2
	note D#, 8
	rest 1
	octave 1
	note A#, 2
	rest 1
	note A#, 8
	rest 1
	octave 2
	note D#, 4
	rest 2
	note D#, 4
	rest 2
	octave 1
	note A#, 2
	rest 1
	note A#, 6
	octave 2
	note D#, 4
	rest 2
	note D_, 8
	rest 1
	octave 1
	note A#, 2
	rest 1
	note A#, 8
	rest 1
	octave 2
	note D_, 4
	rest 2
	note D_, 4
	rest 2
	octave 1
	note A#, 2
	rest 1
	note A#, 6
	octave 2
	note D_, 4
	rest 2
	note D#, 8
	rest 1
	octave 1
	note A#, 2
	rest 1
	note A#, 8
	sound_ret

.phrase5:
	rest 1
	octave 2
	note D#, 4
	rest 2
	note D#, 4
	rest 2
	octave 1
	note A#, 2
	rest 1
	note A#, 6
	octave 2
	note D#, 4
	rest 2
	note C_, 8
	rest 1
	note F_, 2
	rest 1
	note F_, 8
	rest 1
	note C_, 4
	rest 2
	note C_, 4
	rest 2
	note F_, 2
	rest 1
	note F_, 6
	note C_, 3
	note D_, 2
	rest 1
	note D#, 8
	rest 1
	octave 1
	note A#, 2
	rest 1
	note A#, 8
	rest 1
	octave 2
	note D#, 4
	rest 2
	note D#, 4
	rest 2
	octave 1
	note A#, 2
	rest 1
	note A#, 6
	octave 2
	note D#, 4
	rest 2
	note D_, 8
	rest 1
	octave 1
	note A#, 2
	rest 1
	note A#, 8
	rest 1
	octave 2
	note D_, 4
	rest 2
	note D_, 4
	rest 2
	octave 1
	note A#, 2
	rest 1
	note A#, 6
	sound_ret

.phrase6:
	octave 2
	note D_, 4
	rest 2
	note F_, 8
	rest 1
	note C_, 2
	rest 1
	note C_, 8
	rest 1
	note F_, 4
	rest 2
	note F_, 4
	rest 2
	note C_, 2
	rest 1
	note C_, 6
	note F_, 4
	rest 2
	octave 1
	note A#, 2
	rest 4
	note A#, 2
	rest 7
	note A#, 2
	sound_ret

.phrase7:
	note F_, 6
	octave 3
	note C_, 3
	note D#, 2
	rest 4
	octave 2
	note A_, 2
	rest 4
	sound_ret

.phrase8:
	note A#, 2
	rest 4
	note A#, 2
	rest 7
	note A#, 2
	rest 4
	note A#, 2
	rest 1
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
	sound_call .phrase5
	sound_call .phrase6
	sound_call .phrase7
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
	sound_call .phrase4
	sound_call .phrase5
	sound_call .phrase6
	sound_call .phrase7
	drum_note 8, 2
	drum_note 8, 2
	drum_note 8, 2
	drum_note 8, 3
	drum_note 8, 3
	drum_note 1, 6
	drum_note 1, 9
	drum_note 1, 6
	drum_note 1, 3
	drum_note 12, 6
	drum_note 8, 3
	drum_note 6, 6
	drum_note 6, 6
	drum_note 6, 3
	drum_note 1, 6
	drum_note 1, 9
	drum_note 1, 6
	drum_note 1, 3
	drum_note 12, 12
	drum_note 9, 12
	sound_ret

.phrase1:
	drum_note 9, 2
	drum_note 8, 2
	drum_note 8, 2
	drum_note 6, 2
	drum_note 6, 2
	drum_note 6, 2
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 3
	drum_note 7, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 3
	drum_note 7, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 3
	drum_note 7, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 8, 3
	drum_note 5, 3
	drum_note 8, 3
	drum_note 12, 3
	drum_note 4, 1
	drum_note 6, 2
	drum_note 5, 2
	drum_note 6, 1
	drum_note 7, 3
	sound_ret

.phrase2:
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 3
	drum_note 7, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 3
	drum_note 7, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 3
	drum_note 7, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 8, 3
	drum_note 5, 3
	drum_note 8, 3
	drum_note 12, 2
	drum_note 8, 1
	drum_note 6, 1
	drum_note 8, 2
	drum_note 8, 2
	drum_note 8, 1
	drum_note 8, 1
	drum_note 8, 2
	drum_note 8, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	sound_ret

.phrase3:
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 3
	drum_note 7, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 3
	drum_note 7, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 3
	drum_note 7, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 8, 3
	drum_note 5, 3
	drum_note 8, 3
	drum_note 12, 3
	drum_note 4, 1
	drum_note 8, 2
	drum_note 7, 3
	drum_note 7, 1
	drum_note 8, 2
	drum_note 9, 3
	drum_note 8, 3
	drum_note 5, 3
	drum_note 8, 3
	drum_note 12, 3
	drum_note 8, 3
	drum_note 5, 3
	drum_note 8, 3
	drum_note 8, 3
	drum_note 6, 3
	sound_ret

.phrase4:
	drum_note 5, 3
	drum_note 6, 3
	drum_note 12, 3
	drum_note 6, 3
	drum_note 8, 3
	drum_note 6, 3
	drum_note 9, 3
	drum_note 8, 3
	drum_note 5, 3
	drum_note 8, 3
	drum_note 12, 3
	drum_note 8, 3
	drum_note 5, 3
	drum_note 8, 3
	drum_note 8, 3
	drum_note 6, 3
	drum_note 5, 3
	drum_note 6, 3
	drum_note 12, 3
	drum_note 6, 3
	drum_note 8, 3
	drum_note 6, 3
	drum_note 9, 3
	drum_note 8, 3
	drum_note 5, 3
	drum_note 6, 3
	drum_note 12, 3
	drum_note 8, 3
	drum_note 8, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 8, 3
	drum_note 5, 3
	drum_note 6, 3
	drum_note 12, 3
	drum_note 6, 3
	drum_note 8, 3
	drum_note 8, 3
	drum_note 8, 2
	drum_note 8, 1
	drum_note 8, 1
	drum_note 8, 2
	drum_note 8, 2
	drum_note 8, 1
	drum_note 8, 1
	drum_note 8, 2
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 6, 2
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 6, 2
	drum_note 12, 3
	drum_note 8, 6
	drum_note 8, 3
	drum_note 8, 6
	drum_note 9, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	sound_ret

.phrase5:
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 3
	drum_note 7, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 3
	drum_note 7, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 3
	drum_note 7, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 3
	drum_note 7, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 3
	drum_note 8, 3
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 3
	drum_note 7, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 6
	drum_note 7, 3
	drum_note 4, 3
	sound_ret

.phrase6:
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 3
	drum_note 7, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 6
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 6
	drum_note 7, 3
	drum_note 4, 3
	drum_note 5, 3
	drum_note 7, 3
	drum_note 12, 2
	drum_note 8, 1
	drum_note 4, 1
	sound_ret

.phrase7:
	drum_note 8, 2
	drum_note 8, 3
	drum_note 6, 3
	drum_note 1, 6
	drum_note 1, 9
	drum_note 1, 6
	drum_note 1, 3
	drum_note 12, 12
	sound_ret
