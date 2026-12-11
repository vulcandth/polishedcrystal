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
	vibrato 10, 2, 4
	note_type 4, 8, 3
	rest 16
	rest 16
	rest 16
	rest 16
	rest 14
	duty_cycle 1
	volume_envelope 10, 3
	octave 3
	note G_, 6
	volume_envelope 10, 4
	octave 4
	note G_, 12
	rest 16
	rest 16
	rest 16
	rest 16
	rest 14
	volume_envelope 10, 3
	octave 3
	note G_, 6
	volume_envelope 10, 4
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
	volume_envelope 10, 2
	octave 3
	sound_call .phrase1
	volume_envelope 10, 3
	octave 4
	note G_, 6
	volume_envelope 10, 2
	octave 3
	note G_, 2
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 2
	sound_call .phrase1
	volume_envelope 10, 3
	octave 4
	note G_, 6
	volume_envelope 10, 2
	octave 3
	note G_, 2
	rest 4
	sound_jump .loop

.phrase1:
	note G_, 2
	rest 4
	volume_envelope 10, 3
	octave 4
	note G_, 6
	volume_envelope 10, 2
	octave 3
	note G_, 2
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 2
	note G_, 2
	rest 4
	sound_ret

Music_SnapCourseSelect_Ch2:
	vibrato 10, 2, 4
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
	note_type 4, 7, 3
	octave 4
	note G_, 6
	sound_call .phrase1
	note D_, 6
	note G_, 6
	sound_call .phrase1
.repeat2:
	note D_, 6
	note G_, 6
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	sound_loop 2, .repeat2
	note D_, 6
	sound_jump .loop

.phrase1:
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	note D_, 6
	note G_, 6
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	note D_, 6
	note G_, 6
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	note D_, 6
	note G_, 6
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	note D_, 6
	note G_, 6
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	note D_, 6
	note G_, 6
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	note D_, 6
	note G_, 6
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	sound_ret

Music_SnapCourseSelect_Ch3:
	note_type 4, 1, 3
	octave 2
	sound_call .phrase1
	note F#, 8
	rest 4
.loop:
	note_type 4, 1, 3
	octave 2
	sound_call .phrase1
	note F#, 8
	rest 4
	sound_call .phrase1
	note F#, 8
	rest 4
	sound_jump .loop

.phrase1:
	note G_, 4
	note F#, 2
	note G_, 2
	rest 10
	note D_, 8
	rest 4
	note D#, 4
	rest 2
	note E_, 5
	rest 1
	note F#, 4
	rest 2
	note G_, 8
	rest 2
	note F#, 8
	note G_, 8
	rest 4
	note A_, 2
	rest 4
	note F#, 8
	rest 4
	note G_, 4
	note F#, 2
	note G_, 2
	rest 10
	note D_, 8
	rest 4
	note D#, 4
	rest 2
	note E_, 5
	rest 1
	note F#, 4
	rest 2
	note G_, 8
	rest 2
	note F#, 8
	note G_, 8
	rest 4
	note A_, 2
	rest 4
	sound_ret

Music_SnapCourseSelect_Ch4:
	toggle_noise 7
	drum_speed 4
	sound_call .phrase1
	sound_call .phrase3
	sound_call .phrase1
	sound_call .phrase3
.loop:
	sound_call .phrase2
	sound_call .phrase3
	sound_call .phrase2
	sound_call .phrase3
	drum_note 12, 2
	drum_note 8, 1
	drum_note 6, 1
	drum_note 8, 2
	drum_note 8, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 6, 4
	drum_note 1, 2
	drum_note 1, 3
	drum_note 7, 2
	drum_note 8, 1
	drum_note 12, 6
	drum_note 12, 3
	drum_note 6, 3
	drum_note 5, 3
	drum_note 6, 3
	drum_note 12, 6
	drum_note 11, 6
	drum_note 12, 6
	drum_note 11, 6
	drum_note 1, 6
	drum_note 1, 4
	drum_note 1, 2
	drum_note 9, 3
	drum_note 6, 1
	drum_note 1, 2
	drum_note 8, 3
	drum_note 7, 1
	drum_note 1, 2
	drum_note 12, 2
	drum_note 8, 2
	drum_note 8, 2
	drum_note 8, 6
	drum_note 12, 2
	drum_note 6, 2
	drum_note 6, 2
	drum_note 6, 4
	drum_note 1, 2
	drum_note 1, 6
	drum_note 12, 6
	drum_note 12, 6
	drum_note 6, 6
	drum_note 12, 4
	drum_note 7, 2
	drum_note 11, 2
	drum_note 7, 4
	drum_note 12, 6
	drum_note 11, 6
	drum_note 1, 2
	drum_note 8, 2
	drum_note 8, 2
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
	drum_note 12, 2
	drum_note 8, 2
	drum_note 8, 2
	drum_note 8, 6
	drum_note 12, 6
	drum_note 4, 4
	drum_note 1, 2
	drum_note 1, 6
	drum_note 12, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 11, 6
	drum_note 12, 6
	drum_note 11, 6
	drum_note 1, 6
	sound_ret

.phrase2:
	drum_note 12, 2
	drum_note 8, 2
	drum_note 8, 2
	drum_note 8, 6
	drum_note 12, 6
	drum_note 5, 4
	drum_note 1, 2
	drum_note 1, 6
	drum_note 12, 6
	drum_note 12, 6
	drum_note 5, 6
	drum_note 12, 6
	drum_note 11, 6
	drum_note 12, 6
	drum_note 11, 6
	drum_note 1, 6
	sound_ret

.phrase3:
	drum_note 1, 4
	drum_note 1, 2
	drum_note 9, 4
	drum_note 1, 2
	drum_note 5, 4
	drum_note 1, 2
	sound_ret
