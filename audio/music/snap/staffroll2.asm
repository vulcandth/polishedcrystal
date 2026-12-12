; Pokémon Snap — Staff Roll 2
; Music by Ikuko Mimori

Music_SnapStaffRoll2:
	channel_count 4
	channel 1, Music_SnapStaffRoll2_Ch1
	channel 2, Music_SnapStaffRoll2_Ch2
	channel 3, Music_SnapStaffRoll2_Ch3
	channel 4, Music_SnapStaffRoll2_Ch4

Music_SnapStaffRoll2_Ch1:
	tempo 154
	volume 7, 7
	vibrato 14, 1, 4
	duty_cycle 2
	octave 4
	note_type 8, 6, 4
	note C_, 12
	octave 3
	note G_, 12
	note F_, 12
	note E_, 12
	note_type 12, 6, 4
	note C_, 12
	note_type 4, 6, 4
	rest 12
	volume_envelope 6, 2
	octave 4
	note C_, 6
	note C_, 6
	volume_envelope 6, 4
	note C_, 12
	rest 16
	rest 16
	rest 16
	rest 16
	rest 8
	sound_call .phrase1
	rest 16
	rest 16
	rest 16
	rest 8
	volume_envelope 6, 2
	sound_call .phrase4
	volume_envelope 6, 0
	note F_, 16
	note F_, 16
	note F_, 16
	note F_, 16
	note F_, 16
	note F_, 15
	rest 1
	volume_envelope 5, 0
	note A_, 16
	note A_, 16
	note A_, 16
	note A_, 16
	note A_, 16
	note A_, 15
	rest 1
	volume_envelope 6, 0
	note G_, 16
	note G_, 16
	note G_, 16
	note G_, 16
	note G_, 16
	note G_, 15
	rest 1
	volume_envelope 5, 0
	octave 5
	note C_, 16
	note C_, 16
	note C_, 16
	note C_, 16
	note C_, 16
	note C_, 15
	rest 7
	volume_envelope 7, 4
	octave 3
	note C_, 6
	note D_, 6
	note E_, 6
	note F_, 6
	note G_, 6
	volume_envelope 7, 7
	note E_, 16
	note E_, 16
	note E_, 15
	rest 1
	volume_envelope 7, 4
	note F_, 6
	note G_, 6
	volume_envelope 7, 7
	note E_, 16
	note E_, 16
	note E_, 16
	note_type 8, 7, 7
	note E_, 15
	note_type 4, 7, 7
	rest 16
	rest 8
	volume_envelope 7, 4
	note C_, 6
	note D_, 6
	note E_, 6
	note F_, 6
	note G_, 6
	volume_envelope 7, 7
	note A_, 16
	note A_, 16
	note A_, 15
	rest 1
	volume_envelope 7, 4
	note B_, 6
	octave 4
	note C_, 6
	volume_envelope 7, 7
	octave 3
	note G_, 16
	note G_, 16
	note G_, 16
	note_type 8, 7, 7
	note G_, 15
	note_type 4, 7, 7
	rest 16
	rest 2
	note_type 12, 7, 7
	sound_call .phrase2
	volume_envelope 7, 4
	note C_, 6
	volume_envelope 6, 2
	octave 3
	note C_, 6
	sound_call .phrase3
	volume_envelope 6, 6
	note B_, 12
	volume_envelope 6, 2
	note F_, 6
	note G_, 6
	note E_, 6
	note C_, 6
	sound_call .phrase3
	volume_envelope 6, 6
	note A_, 12
	volume_envelope 6, 2
	note F_, 6
	note G_, 6
	note E_, 6
	note C_, 6
	note D_, 6
	note E_, 6
	note F_, 6
	note G_, 6
	note_type 8, 6, 4
	note A_, 12
	note_type 4, 6, 4
	rest 12
	volume_envelope 6, 6
	octave 4
	note G_, 12
	volume_envelope 6, 2
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	octave 3
	note_type 8, 6, 4
	note G_, 12
	note_type 4, 6, 4
	rest 12
	volume_envelope 6, 2
	note F_, 6
	note G_, 6
	volume_envelope 6, 4
	note E_, 12
	volume_envelope 6, 2
	note D_, 6
	note E_, 6
	note_type 8, 6, 4
	note C_, 9
	note_type 4, 6, 4
	rest 6
	note_type 12, 7, 7
	sound_call .phrase2
	octave 3
	note_type 12, 7, 7
	sound_call .phrase2
	rest 16
	rest 16
	rest 16
	sound_call .phrase1
	rest 8
	note_type 12, 6, 0
	note F_, 16
	note_type 4, 6, 2
	sound_call .phrase4
	note_type 12, 5, 0
	note A_, 16
	note_type 4, 6, 2
	sound_call .phrase4
	note_type 12, 6, 0
	note G_, 16
	note_type 4, 6, 2
	sound_call .phrase4
	octave 5
	note_type 12, 5, 0
	note C_, 16
	octave 4
	note_type 4, 6, 2
	note C_, 6
	note C_, 6
	volume_envelope 6, 4
	note C_, 12
.repeat1:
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
	rest 16
	sound_loop 2, .repeat1
	tempo 157
	rest 12
	tempo 172
	rest 12
	tempo 191
	rest 16
	rest 16
	rest 16
	sound_ret

.phrase1:
	volume_envelope 6, 2
	note C_, 6
	note C_, 6
	volume_envelope 6, 4
	note C_, 12
	rest 16
	rest 16
	rest 16
	rest 16
	rest 8
	volume_envelope 6, 2
	note C_, 6
	note C_, 6
	volume_envelope 6, 4
	note C_, 12
	rest 16
	sound_ret

.phrase2:
	note G_, 12
	note A_, 12
	note B_, 12
	octave 4
	note_type 8, 7, 7
	note C_, 12
	note_type 4, 7, 7
	note D_, 12
	sound_ret

.phrase3:
	note D_, 6
	note E_, 6
	note F_, 6
	note G_, 6
	note_type 8, 6, 4
	note E_, 15
	note_type 4, 6, 4
	rest 6
	sound_ret

.phrase4:
	note C_, 6
	note C_, 6
	volume_envelope 6, 4
	note C_, 12
	rest 16
	rest 8
	sound_ret

Music_SnapStaffRoll2_Ch2:
	duty_cycle 2
	note_type 4, 3, 2
	octave 4
	note C_, 4
	octave 3
	note B_, 4
	note G_, 4
	note F_, 4
	note E_, 4
	note C_, 4
	note G_, 4
	note F_, 4
	note E_, 4
	note C_, 4
	octave 2
	note B_, 4
	note G_, 4
	octave 3
	note C_, 4
	octave 2
	note B_, 4
	note G_, 4
	note F_, 4
	note E_, 4
	note C_, 4
	octave 1
	note B_, 3
	octave 2
	note C_, 1
	rest 2
	note E_, 3
	note G_, 3
	note B_, 3
	octave 3
	note C_, 3
	note E_, 3
	note G_, 3
	volume_envelope 5, 4
	sound_call .phrase6
	note G_, 6
	volume_envelope 5, 4
	sound_call .phrase6
	note G_, 6
	sound_call .phrase1
	sound_call .phrase1
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
	sound_call .phrase4
	note D_, 6
	sound_call .phrase2
	sound_call .phrase3
	sound_call .phrase4
	note D_, 6
	note G_, 6
	note E_, 6
	note C_, 6
	sound_call .phrase4
	note D_, 6
	sound_call .phrase1
	sound_call .phrase1
	volume_envelope 5, 2
	sound_call .phrase5
	octave 3
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	octave 3
	note C_, 6
	volume_envelope 5, 2
	sound_call .phrase5
	octave 3
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	volume_envelope 3, 3
	octave 3
	note C_, 11
.repeat1:
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	sound_loop 2, .repeat1
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 3
	rest 12
	rest 12
	rest 16
	rest 16
	rest 16
	sound_ret

.phrase1:
	volume_envelope 5, 2
	octave 4
	note C_, 6
	volume_envelope 3, 2
	octave 3
	note C_, 6
	octave 4
	note C_, 6
	volume_envelope 5, 2
	note C_, 6
	volume_envelope 3, 2
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	octave 3
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	octave 3
	note C_, 6
	note B_, 6
	octave 4
	note C_, 6
	octave 3
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	octave 3
	note C_, 6
	volume_envelope 5, 2
	octave 4
	note C_, 6
	volume_envelope 3, 2
	octave 3
	note C_, 6
	octave 4
	note C_, 6
	volume_envelope 5, 2
	note C_, 6
	volume_envelope 3, 2
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	octave 3
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	octave 3
	note C_, 6
	note B_, 6
	octave 4
	note C_, 6
	octave 3
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	octave 3
	note C_, 6
	sound_ret

.phrase2:
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	octave 3
	note C_, 6
	note B_, 6
	octave 4
	note C_, 6
	octave 3
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	volume_envelope 5, 2
	note C_, 6
	volume_envelope 3, 2
	octave 3
	note B_, 6
	volume_envelope 5, 2
	octave 4
	note C_, 6
	note C_, 6
	volume_envelope 3, 2
	octave 3
	note C_, 6
	volume_envelope 5, 2
	octave 4
	note D_, 6
	volume_envelope 3, 2
	octave 3
	note C_, 6
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	octave 3
	note C_, 6
	note B_, 6
	octave 4
	note C_, 6
	octave 3
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	volume_envelope 5, 2
	note C_, 6
	volume_envelope 3, 2
	octave 3
	note B_, 6
	volume_envelope 5, 2
	octave 4
	note C_, 6
	note C_, 6
	volume_envelope 3, 2
	octave 3
	note C_, 6
	volume_envelope 5, 2
	note G_, 6
	volume_envelope 3, 2
	note C_, 6
	note F_, 6
	note C_, 6
	sound_ret

.phrase3:
	octave 4
	note C_, 6
	octave 3
	note C_, 6
	note B_, 6
	octave 4
	note C_, 6
	octave 3
	note F_, 6
	note C_, 6
	octave 4
	note C_, 6
	volume_envelope 5, 2
	note C_, 6
	volume_envelope 3, 2
	octave 3
	note B_, 6
	volume_envelope 5, 2
	octave 4
	note C_, 6
	note C_, 6
	volume_envelope 3, 2
	octave 3
	note C_, 6
	volume_envelope 5, 2
	octave 4
	note D_, 6
	volume_envelope 3, 2
	octave 3
	note C_, 6
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	octave 3
	note C_, 6
	note B_, 6
	octave 4
	note C_, 6
	octave 3
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	volume_envelope 5, 2
	note C_, 6
	volume_envelope 3, 2
	octave 3
	note B_, 6
	volume_envelope 5, 2
	octave 4
	note C_, 6
	note C_, 6
	volume_envelope 3, 2
	octave 3
	note C_, 6
	volume_envelope 5, 2
	note G_, 6
	volume_envelope 3, 3
	note C_, 11
	rest 1
	volume_envelope 3, 2
	note E_, 6
	note C_, 6
	sound_ret

.phrase4:
	octave 2
	note G_, 6
	octave 3
	note C_, 6
	note E_, 6
	octave 2
	note A#, 6
	octave 3
	note D_, 6
	note F_, 6
	note A_, 6
	note G_, 6
	note F_, 6
	note E_, 6
	note C_, 6
	note G_, 6
	note F_, 6
	note E_, 6
	note C_, 6
	note D_, 6
	note E_, 6
	note F_, 6
	note G_, 6
	note F_, 6
	sound_ret

.phrase5:
	octave 4
	note C_, 6
	volume_envelope 3, 2
	octave 3
	note C_, 6
	octave 4
	note C_, 6
	volume_envelope 5, 2
	note C_, 6
	volume_envelope 3, 2
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	octave 3
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	octave 3
	note C_, 6
	note B_, 6
	octave 4
	note C_, 6
	sound_ret

.phrase6:
	octave 4
	note C_, 7
	rest 11
	note C_, 7
	rest 16
	rest 13
	volume_envelope 3, 2
	octave 2
	note C_, 6
	note E_, 6
	note G_, 6
	note B_, 6
	octave 3
	note C_, 6
	octave 2
	note B_, 6
	sound_ret

Music_SnapStaffRoll2_Ch3:
	note_type 4, 1, 0
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	volume_envelope 1, 13
	octave 2
	sound_call .phrase4
	note G_, 10
	rest 2
	sound_call .phrase1
	sound_call .phrase2
	note G_, 10
	rest 2
	note C_, 15
	rest 3
	note F_, 15
	rest 3
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 16
	rest 2
	note E_, 6
	note F_, 6
	note C_, 10
	sound_call .phrase3
	rest 2
	octave 1
	note A#, 10
	rest 2
	octave 2
	sound_call .phrase4
	note G_, 10
	rest 2
	note C_, 15
	rest 3
	note G_, 15
	rest 3
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 16
	rest 2
	note F_, 6
	note G_, 6
	note C_, 10
	sound_call .phrase3
	rest 2
	octave 1
	note A#, 10
	rest 2
	octave 2
	note C_, 15
	rest 3
	note G_, 10
	rest 2
	note C_, 6
	octave 1
	note A#, 15
	rest 3
	octave 2
	note F_, 10
	rest 2
	octave 1
	note A#, 6
	note A_, 15
	rest 3
	octave 2
	note E_, 10
	rest 2
	octave 1
	note A_, 6
	note A#, 10
	rest 2
	octave 2
	note F_, 10
	rest 2
	octave 1
	note A#, 10
	rest 2
	octave 2
	sound_call .phrase1
	sound_call .phrase2
	note G_, 10
	rest 2
	sound_call .phrase4
	pitch_slide 1, 2, F_
	note G_, 12
	note_type 12, 1, 13
	note C_, 16
	sound_ret

.phrase1:
	note C_, 15
	rest 3
	note G_, 15
	rest 3
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 16
	rest 2
	note E_, 6
	note G_, 6
	note C_, 10
	rest 2
	note C_, 15
	rest 3
	note G_, 15
	rest 3
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 12
	note C_, 6
	note E_, 6
	note C_, 6
	octave 1
	note G_, 6
	note B_, 6
	octave 2
	note C_, 15
	rest 3
	note G_, 15
	rest 3
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 16
	rest 2
	note E_, 6
	note G_, 6
	note C_, 10
	rest 2
	note C_, 15
	rest 3
	note G_, 15
	rest 3
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 12
	note C_, 6
	note D#, 6
	note E_, 6
	note G_, 10
	rest 2
	note C_, 15
	rest 3
	note G_, 15
	rest 3
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 16
	rest 2
	note E_, 6
	sound_ret

.phrase2:
	note G_, 6
	note C_, 10
	rest 2
	note C_, 15
	rest 3
	note G_, 15
	rest 3
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 12
	note C_, 6
	note E_, 6
	note C_, 6
	pitch_slide 1, 2, F_
	note G_, 12
	note C_, 15
	rest 3
	note G_, 15
	rest 3
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 16
	rest 2
	note E_, 6
	note G_, 6
	note C_, 10
	rest 2
	note C_, 15
	rest 3
	note G_, 15
	rest 3
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 12
	note C_, 6
	note D#, 6
	note E_, 6
	sound_ret

.phrase3:
	rest 2
	note C_, 15
	rest 3
	note G_, 15
	rest 3
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 12
	note C_, 6
	note E_, 6
	note C_, 6
	octave 1
	note G_, 6
	note B_, 6
	octave 2
	note C_, 15
	rest 3
	note G_, 10
	rest 2
	note C_, 6
	octave 1
	note A#, 15
	rest 3
	octave 2
	note F_, 10
	rest 2
	octave 1
	note A#, 6
	note A_, 15
	rest 3
	octave 2
	note E_, 10
	rest 2
	octave 1
	note A_, 6
	note A#, 10
	rest 2
	octave 2
	note F_, 10
	sound_ret

.phrase4:
	note C_, 15
	rest 3
	note G_, 15
	rest 3
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 16
	rest 2
	note E_, 6
	note G_, 6
	note C_, 10
	rest 2
	note C_, 15
	rest 3
	note G_, 15
	rest 3
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 12
	note C_, 6
	note D#, 6
	note E_, 6
	sound_ret

Music_SnapStaffRoll2_Ch4:
	toggle_noise 7
	drum_speed 4
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	sound_call .phrase4
	drum_note 12, 6
	drum_note 8, 6
	drum_note 12, 12
	sound_call .phrase4
	drum_note 12, 12
	drum_note 12, 6
	drum_note 8, 6
	sound_call .phrase1
	drum_note 12, 6
	drum_note 8, 6
	sound_call .phrase2
	sound_call .phrase3
	drum_note 2, 6
	sound_call .phrase2
	sound_call .phrase3
	drum_note 2, 6
	drum_note 12, 6
	sound_call .phrase6
	drum_note 1, 6
	sound_call .phrase6
	drum_note 1, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 2, 6
	sound_call .phrase1
	drum_note 12, 6
	drum_note 8, 6
	sound_call .phrase4
	drum_note 12, 12
	drum_note 12, 6
	drum_note 8, 6
	sound_call .phrase4
	sound_call .phrase5
	drum_note 4, 12
	drum_note 9, 12
	drum_note 7, 12
	sound_call .phrase5
	drum_note 4, 12
	drum_note 9, 12
	drum_note 7, 12
	drum_note 12, 12
	drum_note 12, 6
	drum_note 8, 6
	rest 16
	rest 16
	rest 16
	sound_ret

.phrase1:
	drum_note 12, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 7, 12
	drum_note 8, 12
	drum_note 9, 12
	drum_note 7, 12
	drum_note 12, 6
	drum_note 8, 6
	drum_note 12, 12
	drum_note 12, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 7, 12
	drum_note 8, 12
	drum_note 9, 12
	drum_note 7, 12
	drum_note 12, 12
	drum_note 12, 6
	drum_note 8, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 7, 12
	drum_note 8, 12
	drum_note 9, 12
	drum_note 7, 12
	drum_note 12, 6
	drum_note 8, 6
	drum_note 12, 12
	drum_note 12, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 7, 12
	drum_note 8, 12
	drum_note 9, 12
	drum_note 7, 12
	drum_note 12, 12
	drum_note 12, 6
	drum_note 8, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 7, 12
	drum_note 8, 12
	drum_note 9, 12
	drum_note 7, 12
	drum_note 12, 6
	drum_note 8, 6
	drum_note 12, 12
	drum_note 12, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 7, 12
	drum_note 8, 12
	drum_note 9, 16
	rest 8
	drum_note 12, 12
	sound_ret

.phrase2:
	drum_note 12, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 4, 6
	drum_note 9, 6
	drum_note 12, 6
	drum_note 2, 6
	drum_note 1, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 4, 6
	drum_note 9, 6
	drum_note 12, 6
	drum_note 2, 6
	drum_note 1, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 4, 6
	drum_note 9, 6
	drum_note 12, 6
	drum_note 2, 6
	drum_note 1, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 2, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 4, 6
	drum_note 9, 6
	drum_note 12, 6
	drum_note 2, 6
	drum_note 1, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 2, 3
	sound_ret

.phrase3:
	drum_note 2, 3
	drum_note 12, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 1, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 1, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 1, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 1, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 4, 6
	drum_note 1, 6
	sound_ret

.phrase4:
	drum_note 12, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 7, 12
	drum_note 8, 12
	drum_note 9, 12
	drum_note 7, 12
	sound_ret

.phrase5:
	drum_note 12, 12
	drum_note 12, 6
	drum_note 8, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 7, 12
	sound_ret

.phrase6:
	drum_note 4, 6
	drum_note 2, 6
	drum_note 1, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 2, 6
	sound_ret
