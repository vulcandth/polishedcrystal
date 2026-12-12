; Pokémon Snap — Prof.Oak's Check
; Music by Ikuko Mimori

Music_SnapOaksCheck:
	channel_count 4
	channel 1, Music_SnapOaksCheck_Ch1
	channel 2, Music_SnapOaksCheck_Ch2
	channel 3, Music_SnapOaksCheck_Ch3
	channel 4, Music_SnapOaksCheck_Ch4

Music_SnapOaksCheck_Ch1:
	tempo 133
	volume 7, 7
	vibrato 14, 1, 4
	note_type 4, 8, 3
	rest 16
	rest 16
	rest 16
.loop:
	duty_cycle 2
	note_type 4, 6, 2
	sound_call .phrase1
	note D_, 6
	note C_, 6
	octave 2
	note A_, 6
	octave 3
	note D_, 6
	octave 2
	note A_, 6
	sound_call .phrase1
	note D_, 6
	note C_, 6
	octave 2
	note A_, 6
	sound_call .phrase2
	note A_, 2
	rest 10
	note G_, 2
	rest 16
	rest 16
	rest 2
	volume_envelope 6, 2
	note C_, 6
	octave 2
	sound_call .phrase2
	note A_, 2
	rest 10
	note G_, 2
	rest 4
	volume_envelope 6, 2
	octave 2
	note A_, 4
	note A_, 4
	note A_, 4
	note A_, 4
	note A_, 4
	note A_, 4
	note A_, 4
	note A_, 4
	note A_, 4
	volume_envelope 6, 4
	octave 3
	note A_, 2
	note B_, 2
	octave 4
	note C_, 2
	note D_, 2
	note E_, 2
	note F#, 2
	note E_, 7
	rest 5
	note E_, 2
	rest 16
	note E_, 2
	rest 10
	note D_, 2
	rest 10
	volume_envelope 6, 3
	octave 3
	note C_, 7
	rest 5
	note C_, 7
	rest 5
	volume_envelope 6, 2
	note C_, 6
	volume_envelope 6, 3
	octave 2
	note B_, 7
	rest 16
	rest 1
	volume_envelope 6, 4
	octave 4
	note E_, 2
	rest 16
	note E_, 2
	rest 10
	note D_, 2
	rest 10
	volume_envelope 6, 2
	octave 3
	note C_, 6
	octave 2
	note B_, 6
	volume_envelope 6, 3
	octave 3
	note C_, 7
	rest 5
	volume_envelope 6, 2
	note E_, 6
	note A_, 2
	note G_, 2
	note F_, 2
	note E_, 2
	note D_, 2
	note C_, 2
	sound_jump .loop

.phrase1:
	octave 3
	note A_, 3
	volume_envelope 6, 3
	note A_, 7
	rest 2
	octave 2
	note A_, 10
	rest 8
	note A_, 10
	rest 2
	note G_, 10
	rest 2
	volume_envelope 6, 2
	octave 3
	note E_, 6
	note C_, 6
	volume_envelope 6, 3
	note D_, 7
	rest 5
	octave 2
	note A_, 7
	rest 5
	volume_envelope 6, 2
	note A_, 6
	octave 3
	note A_, 3
	volume_envelope 6, 3
	note A_, 7
	rest 2
	octave 2
	note A_, 10
	rest 8
	note A_, 10
	rest 2
	note G_, 10
	rest 2
	volume_envelope 6, 2
	octave 3
	note E_, 6
	note C_, 6
	sound_ret

.phrase2:
	note B_, 6
	volume_envelope 6, 3
	octave 3
	note C_, 7
	rest 11
	volume_envelope 6, 4
	note A_, 2
	rest 16
	sound_ret

Music_SnapOaksCheck_Ch2:
	note_type 4, 8, 3
	rest 16
	rest 16
	rest 16
.loop:
	duty_cycle 2
	note_type 4, 4, 2
	octave 3
	sound_call .phrase1
	note A_, 6
	note A_, 6
	note E_, 6
	note A_, 6
	note E_, 6
	octave 3
	sound_call .phrase1
	note A_, 6
	note A_, 6
	note E_, 6
	sound_call .phrase2
	note E_, 2
	rest 10
	note D_, 2
	rest 16
	rest 16
	rest 2
	volume_envelope 4, 2
	octave 2
	note A_, 6
	sound_call .phrase2
	note E_, 2
	rest 10
	note D_, 2
	rest 6
	volume_envelope 4, 2
	note C_, 4
	note C_, 4
	note C_, 4
	note C_, 4
	note C_, 4
	note C_, 4
	note C_, 4
	note C_, 4
	note C_, 4
	note C_, 4
	volume_envelope 4, 3
	note C_, 7
	rest 11
	volume_envelope 4, 4
	note A_, 2
	rest 16
	note A_, 2
	rest 10
	note G_, 2
	rest 10
	volume_envelope 4, 3
	octave 2
	note A_, 7
	rest 5
	note A_, 7
	rest 5
	volume_envelope 4, 2
	note A_, 6
	volume_envelope 4, 3
	note G_, 7
	rest 16
	rest 1
	volume_envelope 4, 4
	octave 3
	note A_, 2
	rest 16
	note A_, 2
	rest 10
	note G_, 2
	rest 10
	volume_envelope 4, 2
	octave 2
	note A_, 6
	note G_, 6
	volume_envelope 4, 3
	note A_, 7
	rest 5
	octave 3
	note C_, 7
	rest 11
	sound_jump .loop

.phrase1:
	note E_, 3
	volume_envelope 4, 3
	note E_, 7
	rest 2
	octave 2
	note E_, 10
	rest 8
	note E_, 10
	rest 2
	note D_, 10
	rest 2
	volume_envelope 4, 2
	octave 3
	note C_, 6
	octave 2
	note A_, 6
	volume_envelope 4, 3
	note A_, 7
	rest 5
	note E_, 7
	rest 5
	volume_envelope 4, 2
	note E_, 6
	octave 3
	note E_, 3
	volume_envelope 4, 3
	note E_, 7
	rest 2
	octave 2
	note E_, 10
	rest 8
	note E_, 10
	rest 2
	note D_, 10
	rest 2
	volume_envelope 4, 2
	octave 3
	note C_, 6
	octave 2
	note A_, 6
	sound_ret

.phrase2:
	note G_, 6
	volume_envelope 4, 3
	note A_, 7
	rest 11
	volume_envelope 4, 4
	octave 3
	note E_, 2
	rest 16
	sound_ret

Music_SnapOaksCheck_Ch3:
	note_type 4, 1, 0
	rest 16
	rest 16
	rest 16
.loop:
	note_type 4, 1, 13
	sound_call .phrase1
	octave 2
	sound_call .phrase2
	octave 2
	pitch_slide 1, 2, F_
	note G_, 6
	sound_call .phrase1
	octave 2
	sound_call .phrase2
	octave 2
	pitch_slide 1, 2, F_
	note G_, 6
	sound_jump .loop

.phrase1:
	octave 1
	note A_, 9
	octave 2
	note C#, 3
	note D_, 6
	note E_, 9
	rest 3
	note F#, 9
	rest 3
	note G_, 9
	rest 3
	octave 1
	note G_, 6
	note A_, 9
	octave 2
	note A_, 9
	note G_, 6
	note E_, 6
	octave 1
	note G_, 3
	note G#, 3
	note A_, 9
	octave 2
	note C#, 3
	note D_, 6
	note E_, 9
	rest 3
	note F#, 9
	rest 3
	note G_, 9
	rest 3
	octave 1
	note G_, 6
	note A_, 9
	octave 2
	note A_, 9
	note G_, 6
	octave 1
	note G_, 6
	octave 2
	pitch_slide 1, 2, F_
	note G_, 6
	octave 1
	note A_, 9
	octave 2
	note C#, 3
	note D_, 6
	note E_, 9
	rest 3
	note F#, 9
	rest 3
	note G_, 9
	rest 3
	octave 1
	note G_, 6
	note A_, 9
	octave 2
	note A_, 9
	note G_, 6
	note E_, 6
	octave 1
	note G_, 3
	note G#, 3
	note A_, 9
	sound_ret

.phrase2:
	note C#, 3
	note D_, 6
	note E_, 9
	rest 3
	note F#, 9
	rest 3
	note G_, 9
	rest 3
	octave 1
	note G_, 6
	note A_, 9
	octave 2
	note A_, 9
	note G_, 6
	octave 1
	note G_, 6
	sound_ret

Music_SnapOaksCheck_Ch4:
	toggle_noise 7
	drum_speed 4
	rest 4
	drum_note 2, 2
	drum_note 2, 2
	drum_note 2, 2
	drum_note 2, 2
	drum_note 2, 3
	drum_note 2, 6
	drum_note 2, 3
	drum_note 2, 12
	drum_note 10, 6
	drum_note 4, 6
.loop:
	sound_call .phrase1
	drum_note 1, 6
	drum_note 2, 9
	drum_note 2, 3
	drum_note 10, 6
	drum_note 2, 6
	drum_note 12, 6
	drum_note 2, 3
	drum_note 2, 3
	drum_note 2, 3
	drum_note 2, 3
	drum_note 2, 3
	drum_note 2, 3
	sound_call .phrase1
	drum_note 1, 6
	drum_note 2, 9
	drum_note 2, 3
	drum_note 1, 6
	drum_note 2, 15
	drum_note 2, 3
	drum_note 2, 3
	drum_note 2, 3
	drum_note 2, 3
.repeat1:
	drum_note 2, 3
	drum_note 2, 12
	drum_note 2, 6
	drum_note 2, 6
	drum_note 12, 6
	drum_note 2, 12
	drum_note 1, 6
	drum_note 2, 9
	drum_note 2, 3
	drum_note 12, 6
	drum_note 2, 6
	drum_note 12, 6
	drum_note 2, 3
	drum_note 2, 3
	drum_note 2, 3
	drum_note 2, 6
	sound_loop 2, .repeat1
	sound_call .phrase2
	drum_note 2, 3
	drum_note 4, 3
	sound_call .phrase2
	drum_note 2, 6
	drum_note 2, 3
	sound_jump .loop

.phrase1:
	drum_note 2, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 2, 6
	drum_note 7, 6
	drum_note 2, 12
	drum_note 1, 6
	drum_note 2, 9
	drum_note 2, 3
	drum_note 1, 6
	drum_note 2, 6
	drum_note 12, 6
	drum_note 2, 3
	drum_note 2, 3
	drum_note 2, 3
	drum_note 2, 3
	drum_note 7, 3
	drum_note 2, 3
	drum_note 2, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 2, 6
	drum_note 7, 6
	drum_note 2, 12
	sound_ret

.phrase2:
	drum_note 2, 3
	drum_note 2, 6
	drum_note 4, 6
	drum_note 2, 6
	drum_note 2, 6
	drum_note 12, 6
	drum_note 2, 12
	drum_note 1, 6
	drum_note 2, 9
	drum_note 2, 3
	drum_note 12, 6
	drum_note 2, 6
	drum_note 12, 6
	drum_note 2, 3
	drum_note 2, 3
	drum_note 2, 3
	sound_ret
