; Pokémon Snap — Approaching Mew
; Music by Ikuko Mimori

Music_SnapApproachingMew:
	channel_count 3
	channel 1, Music_SnapApproachingMew_Ch1
	channel 3, Music_SnapApproachingMew_Ch3
	channel 4, Music_SnapApproachingMew_Ch4

Music_SnapApproachingMew_Ch1:
	tempo 159
	volume 7, 7
	duty_cycle 0
	note_type 12, 2, 5
	octave 3
	pitch_slide 1, 4, C_
	note A#, 8
	duty_cycle 2
	volume_envelope 4, 1
	octave 1
	pitch_slide 1, 1, C_
	note F_, 2
	volume_envelope 3, 1
	pitch_slide 1, 1, C_
	note F_, 2
	rest 4
	volume_envelope 4, 1
	pitch_slide 1, 1, C_
	note F_, 2
	volume_envelope 3, 1
	pitch_slide 1, 1, C_
	note F_, 2
	rest 4
	volume_envelope 5, 1
	pitch_slide 1, 1, C_
	note F_, 2
	volume_envelope 4, 1
	pitch_slide 1, 1, C_
	note F_, 2
	rest 4
	volume_envelope 6, 1
	pitch_slide 1, 1, C_
	note F_, 2
	volume_envelope 5, 1
	pitch_slide 1, 1, C_
	note F_, 2
	rest 4
	tempo 152
	volume_envelope 7, 1
	pitch_slide 1, 1, C_
	note F_, 2
	volume_envelope 6, 1
	pitch_slide 1, 1, C_
	note F_, 2
	rest 4
	tempo 146
	volume_envelope 7, 1
	pitch_slide 1, 1, C_
	note F_, 2
	pitch_slide 1, 1, C_
	note F_, 2
	rest 4
	tempo 140
	pitch_slide 1, 1, C_
	note F_, 2
	pitch_slide 1, 1, C_
	note F_, 2
	rest 4
	tempo 134
	sound_call .phrase1
	rest 4
	tempo 128
	sound_call .phrase1
	rest 4
	tempo 124
	sound_call .phrase1
	rest 4
.loop:
	tempo 119
	duty_cycle 2
	note_type 12, 8, 1
	octave 1
	pitch_slide 1, 1, C_
	note F_, 2
	volume_envelope 7, 1
	pitch_slide 1, 1, C_
	note F_, 2
	rest 4
	sound_call .phrase1
	rest 4
	sound_jump .loop

.phrase1:
	volume_envelope 8, 1
	pitch_slide 1, 1, C_
	note F_, 2
	volume_envelope 7, 1
	pitch_slide 1, 1, C_
	note F_, 2
	sound_ret

Music_SnapApproachingMew_Ch3:
	note_type 12, 1, 0
	rest 8
	volume_envelope 2, 3
	octave 1
	pitch_slide 1, 1, F#
	note B_, 1
.repeat1:
	rest 1
	pitch_slide 1, 1, F#
	note B_, 1
	rest 5
	pitch_slide 1, 1, F#
	note B_, 1
	rest 1
	pitch_slide 1, 1, F#
	note B_, 1
	rest 5
	pitch_slide 1, 1, F#
	note B_, 1
	rest 1
	pitch_slide 1, 1, F#
	note B_, 1
	rest 5
	pitch_slide 1, 1, F#
	note B_, 1
	rest 1
	pitch_slide 1, 1, F#
	note B_, 1
	rest 5
	pitch_slide 1, 1, F#
	note B_, 1
	sound_loop 2, .repeat1
	rest 1
	pitch_slide 1, 1, F#
	sound_call .phrase1
.loop:
	note_type 12, 2, 3
	octave 1
	pitch_slide 1, 1, F#
	note B_, 1
	rest 1
	pitch_slide 1, 1, F#
	sound_call .phrase1
	sound_jump .loop

.phrase1:
	note B_, 1
	rest 5
	pitch_slide 1, 1, F#
	note B_, 1
	rest 1
	pitch_slide 1, 1, F#
	note B_, 1
	rest 5
	sound_ret

Music_SnapApproachingMew_Ch4:
	toggle_noise 7
	drum_speed 12
	drum_note 10, 8
.repeat1:
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 2
	sound_loop 2, .repeat1
	sound_call .phrase1
	drum_note 5, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 5, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 2
	sound_call .phrase1
.loop:
	drum_note 5, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 5, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 2
	sound_jump .loop

.phrase1:
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 5, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 2
	sound_ret
