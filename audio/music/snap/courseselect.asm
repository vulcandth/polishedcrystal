; Pokémon Snap — Course Select
; Music by Ikuko Mimori

Music_SnapCourseSelect:
	channel_count 4
	channel 1, Music_SnapCourseSelect_Ch1
	channel 2, Music_SnapCourseSelect_Ch2
	channel 3, Music_SnapCourseSelect_Ch3
	channel 4, Music_SnapCourseSelect_Ch4

Music_SnapCourseSelect_Ch1:
	tempo 165
	volume 7, 7
	note_type 4, 8, 3
	rest 16
	rest 16
	rest 16
	rest 16
	rest 14
	duty_cycle 2
	volume_envelope 6, 2
	octave 3
	note G_, 6
	volume_envelope 6, 4
	octave 4
	note G_, 12
	rest 16
	rest 16
	rest 16
	rest 16
	rest 14
	volume_envelope 6, 2
	octave 3
	note G_, 6
	volume_envelope 6, 4
	octave 4
	note G_, 12
.loop:
	note_type 4, 8, 3
	rest 16
	rest 16
	rest 16
	rest 16
	rest 14
	duty_cycle 1
	volume_envelope 7, 2
	octave 3
.repeat1:
	note G_, 2
	rest 4
	duty_cycle 2
	volume_envelope 6, 2
	octave 4
	note G_, 6
	duty_cycle 1
	volume_envelope 7, 2
	octave 3
	note G_, 2
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 2
	sound_loop 3, .repeat1
	note G_, 2
	rest 4
	duty_cycle 2
	volume_envelope 6, 2
	octave 4
	note G_, 6
	duty_cycle 1
	volume_envelope 7, 2
	octave 3
	note G_, 2
	rest 4
	sound_jump .loop

Music_SnapCourseSelect_Ch2:
	note_type 4, 8, 3
.repeat1:
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	sound_loop 2, .repeat1
.loop:
	duty_cycle 2
	note_type 4, 4, 2
	octave 3
	note G_, 6
	sound_call .phrase1
	note D_, 6
	note G_, 6
	sound_call .phrase1
.repeat2:
	note D_, 6
	note G_, 6
	octave 2
	note B_, 6
	octave 3
	note C_, 6
	sound_loop 2, .repeat2
	note D_, 6
	sound_jump .loop

.phrase1:
	octave 2
	note B_, 6
	octave 3
	note C_, 6
	note D_, 6
	note G_, 6
	octave 2
	note B_, 6
	octave 3
	note C_, 6
	note D_, 6
	note G_, 6
	octave 2
	note B_, 6
	octave 3
	note C_, 6
	note D_, 6
	note G_, 6
	octave 2
	note B_, 6
	octave 3
	note C_, 6
	note D_, 6
	note G_, 6
	octave 2
	note B_, 6
	octave 3
	note C_, 6
	note D_, 6
	note G_, 6
	octave 2
	note B_, 6
	octave 3
	note C_, 6
	note D_, 6
	note G_, 6
	octave 2
	note B_, 6
	octave 3
	note C_, 6
	sound_ret

Music_SnapCourseSelect_Ch3:
	note_type 4, 1, 13
	octave 2
	sound_call .phrase1
	sound_call .phrase2
	note F#, 7
	rest 5
.loop:
	note_type 4, 1, 13
	octave 2
	sound_call .phrase1
	sound_call .phrase2
	note F#, 7
	rest 5
	sound_call .phrase1
	sound_call .phrase2
	note F#, 9
	rest 3
	sound_jump .loop

.phrase1:
	note G_, 4
	note F#, 2
	note G_, 7
	rest 5
	note D_, 7
	rest 5
	note D#, 6
	note E_, 6
	note F#, 6
	note G_, 9
	rest 1
	note F#, 8
	note G_, 7
	rest 5
	note A_, 6
	note F#, 7
	rest 5
	note G_, 4
	note F#, 2
	note G_, 7
	rest 5
	note D_, 7
	rest 5
	note D#, 6
	sound_ret

.phrase2:
	note E_, 6
	note F#, 6
	note G_, 9
	rest 1
	note F#, 8
	note G_, 7
	rest 5
	note A_, 6
	sound_ret

Music_SnapCourseSelect_Ch4:
	toggle_noise 7
	drum_speed 4
	sound_call .phrase1
.loop:
	sound_call .phrase1
	drum_note 12, 6
	drum_note 8, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 4, 4
	drum_note 1, 2
	drum_note 1, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 2, 6
	drum_note 12, 6
	drum_note 2, 6
	drum_note 1, 6
	drum_note 1, 4
	drum_note 1, 2
	drum_note 9, 4
	drum_note 1, 2
	drum_note 8, 3
	drum_note 7, 1
	drum_note 1, 2
	drum_note 12, 6
	drum_note 8, 6
	drum_note 12, 6
	drum_note 4, 4
	drum_note 1, 2
	drum_note 1, 6
	drum_note 12, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 12, 4
	drum_note 7, 2
	drum_note 2, 2
	drum_note 7, 4
	drum_note 12, 6
	drum_note 2, 6
	drum_note 1, 6
	drum_note 1, 4
	drum_note 1, 2
	drum_note 9, 3
	drum_note 7, 1
	drum_note 1, 2
	drum_note 8, 3
	drum_note 7, 1
	drum_note 1, 2
	sound_jump .loop

.phrase1:
	drum_note 12, 6
	drum_note 8, 6
	drum_note 12, 6
	drum_note 4, 4
	drum_note 1, 2
	drum_note 1, 6
	drum_note 12, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 2, 6
	drum_note 12, 6
	drum_note 2, 6
	drum_note 1, 6
	drum_note 1, 4
	drum_note 1, 2
	drum_note 9, 4
	drum_note 1, 2
	drum_note 4, 4
	drum_note 1, 2
	drum_note 12, 6
	drum_note 8, 6
	drum_note 12, 6
	drum_note 4, 4
	drum_note 1, 2
	drum_note 1, 6
	drum_note 12, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 2, 6
	drum_note 12, 6
	drum_note 2, 6
	drum_note 1, 6
	drum_note 1, 4
	drum_note 1, 2
	drum_note 9, 4
	drum_note 1, 2
	drum_note 4, 4
	drum_note 1, 2
	sound_ret
