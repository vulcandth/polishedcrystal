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
	vibrato 10, 2, 4
	note_type 4, 8, 3
	rest 16
	rest 16
	rest 16
.loop:
	duty_cycle 2
	note_type 4, 10, 2
	sound_call .phrase1
	note C_, 6
	octave 3
	note A_, 4
	rest 2
	octave 4
	note D_, 6
	octave 3
	note A_, 4
	rest 2
	sound_call .phrase1
	note C_, 6
	octave 3
	note A_, 5
	rest 1
	sound_call .phrase2
	rest 16
	rest 16
	rest 2
	volume_envelope 10, 2
	octave 4
	note C_, 5
	rest 1
	octave 3
	sound_call .phrase2
	rest 4
	volume_envelope 10, 2
	note A_, 4
	note A_, 4
	volume_envelope 8, 2
	note A_, 4
	volume_envelope 10, 2
	note A_, 4
	note A_, 4
	note A_, 4
	note A_, 4
	note A_, 4
	note A_, 4
	volume_envelope 10, 4
	note A_, 2
	volume_envelope 8, 4
	note B_, 2
	octave 4
	note C_, 2
	note D_, 2
	note E_, 2
	note F#, 2
	volume_envelope 10, 4
	note E_, 4
	rest 8
	sound_call .phrase3
	rest 7
	note C_, 5
	rest 7
	note C_, 5
	rest 1
	octave 3
	note B_, 5
	rest 16
	rest 3
	volume_envelope 10, 4
	octave 4
	sound_call .phrase3
	rest 1
	octave 3
	note B_, 5
	rest 1
	octave 4
	note C_, 5
	rest 7
	note E_, 5
	rest 1
	volume_envelope 8, 2
	note A_, 2
	note G_, 2
	note F_, 2
	note E_, 2
	note D_, 2
	note C_, 2
	sound_jump .loop

.phrase1:
	octave 4
	note A_, 3
	note A_, 3
	rest 6
	octave 3
	note A_, 10
	rest 8
	note A_, 10
	rest 2
	note G_, 10
	rest 2
	volume_envelope 8, 2
	octave 4
	note E_, 6
	volume_envelope 10, 2
	note C_, 6
	note D_, 6
	rest 6
	octave 3
	note A_, 4
	rest 8
	note A_, 4
	rest 2
	octave 4
	note A_, 3
	note A_, 3
	rest 6
	octave 3
	note A_, 10
	rest 8
	note A_, 10
	rest 2
	note G_, 10
	rest 2
	volume_envelope 8, 2
	octave 4
	note E_, 6
	volume_envelope 10, 2
	note C_, 6
	note D_, 6
	sound_ret

.phrase2:
	note B_, 5
	rest 1
	octave 4
	note C_, 5
	rest 13
	volume_envelope 10, 4
	octave 3
	note A_, 2
	rest 16
	note A_, 2
	rest 10
	note G_, 2
	sound_ret

.phrase3:
	note E_, 2
	rest 16
	note E_, 2
	rest 10
	note D_, 2
	rest 10
	volume_envelope 10, 2
	note C_, 5
	sound_ret

Music_SnapOaksCheck_Ch2:
	vibrato 10, 2, 4
	note_type 4, 8, 3
	rest 16
	rest 16
	rest 16
.loop:
	duty_cycle 2
	note_type 4, 7, 2
	sound_call .phrase1
	note A_, 6
	volume_envelope 7, 2
	note E_, 4
	rest 2
	volume_envelope 5, 2
	note A_, 6
	volume_envelope 7, 2
	note E_, 4
	rest 2
	sound_call .phrase1
	note A_, 6
	volume_envelope 7, 2
	note E_, 5
	sound_call .phrase2
	note E_, 2
	rest 10
	note D_, 2
	rest 16
	rest 16
	rest 2
	volume_envelope 7, 2
	note A_, 5
	sound_call .phrase2
	note E_, 2
	rest 10
	note D_, 2
	rest 6
	volume_envelope 7, 2
	octave 4
	note C_, 4
	note C_, 4
	volume_envelope 5, 2
	note C_, 4
	volume_envelope 7, 2
	note C_, 4
	note C_, 4
	note C_, 4
	note C_, 4
	note C_, 4
	note C_, 4
	note C_, 4
	volume_envelope 5, 2
	note C_, 4
	rest 14
	volume_envelope 7, 4
	octave 3
	sound_call .phrase3
	rest 7
	note A_, 5
	rest 7
	note A_, 5
	rest 1
	note G_, 5
	rest 16
	rest 3
	volume_envelope 7, 4
	sound_call .phrase3
	rest 1
	note G_, 5
	rest 1
	note A_, 5
	rest 7
	octave 4
	note C_, 5
	rest 13
	sound_jump .loop

.phrase1:
	octave 4
	note E_, 3
	note E_, 3
	rest 6
	octave 3
	note E_, 10
	rest 8
	note E_, 10
	rest 2
	note D_, 10
	rest 2
	octave 4
	note C_, 6
	volume_envelope 5, 2
	octave 3
	note A_, 6
	note A_, 6
	rest 6
	volume_envelope 7, 2
	note E_, 4
	rest 8
	note E_, 4
	rest 2
	octave 4
	note E_, 3
	note E_, 3
	rest 6
	octave 3
	note E_, 10
	rest 8
	note E_, 10
	rest 2
	note D_, 10
	rest 2
	octave 4
	note C_, 6
	volume_envelope 5, 2
	octave 3
	note A_, 6
	note A_, 6
	sound_ret

.phrase2:
	rest 1
	note G_, 5
	rest 1
	note A_, 5
	rest 13
	volume_envelope 7, 4
	note E_, 2
	rest 16
	sound_ret

.phrase3:
	note A_, 2
	rest 16
	note A_, 2
	rest 10
	note G_, 2
	rest 10
	volume_envelope 7, 2
	note A_, 5
	sound_ret

Music_SnapOaksCheck_Ch3:
	note_type 4, 1, 0
	rest 16
	rest 16
	rest 16
.loop:
	note_type 4, 1, 3
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
	sound_jump .loop

.phrase1:
	octave 1
	note A_, 8
	rest 1
	octave 2
	note C#, 2
	rest 1
	note D_, 5
	rest 1
	note E_, 7
	rest 5
	note F#, 7
	rest 5
	note G_, 5
	rest 7
	octave 1
	note G_, 4
	rest 2
	note A_, 8
	rest 1
	octave 2
	note A_, 4
	rest 5
	note G_, 4
	rest 2
	note E_, 4
	rest 2
	octave 1
	note G_, 3
	note G#, 3
	note A_, 8
	rest 1
	octave 2
	note C#, 2
	rest 1
	note D_, 5
	rest 1
	note E_, 7
	rest 5
	note F#, 7
	rest 5
	note G_, 5
	rest 7
	octave 1
	note G_, 4
	rest 2
	note A_, 8
	rest 1
	octave 2
	note A_, 4
	rest 5
	note G_, 4
	rest 2
	octave 1
	note G_, 4
	rest 2
	octave 2
	pitch_slide 1, 2, F_
	note G_, 6
	octave 1
	note A_, 8
	rest 1
	octave 2
	note C#, 2
	rest 1
	sound_ret

.phrase2:
	note D_, 5
	rest 1
	note E_, 7
	rest 5
	note F#, 7
	rest 5
	note G_, 5
	rest 7
	octave 1
	note G_, 4
	rest 2
	note A_, 8
	rest 1
	octave 2
	note A_, 4
	rest 5
	note G_, 4
	rest 2
	note E_, 4
	rest 2
	octave 1
	note G_, 3
	note G#, 3
	note A_, 8
	rest 1
	octave 2
	note C#, 2
	rest 1
	note D_, 5
	rest 1
	note E_, 7
	rest 5
	note F#, 7
	rest 5
	note G_, 5
	rest 7
	octave 1
	note G_, 4
	rest 2
	note A_, 8
	sound_ret

.phrase3:
	rest 1
	octave 2
	note A_, 4
	rest 5
	note G_, 4
	rest 2
	octave 1
	note G_, 4
	rest 2
	octave 2
	pitch_slide 1, 2, F_
	note G_, 6
	sound_ret

Music_SnapOaksCheck_Ch4:
	toggle_noise 7
	drum_speed 4
	drum_note 3, 2
	drum_note 3, 2
	drum_note 11, 2
	drum_note 11, 2
	drum_note 2, 2
	drum_note 11, 2
	drum_note 2, 3
	drum_note 2, 6
	drum_note 2, 3
	drum_note 2, 12
	drum_note 10, 2
	drum_note 5, 1
	drum_note 5, 1
	drum_note 5, 2
	drum_note 5, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 6, 2
.loop:
	sound_call .phrase1
	sound_call .phrase4
	drum_note 10, 3
	drum_note 3, 3
	sound_call .phrase5
	drum_note 11, 2
	drum_note 6, 1
	drum_note 11, 1
	drum_note 6, 2
	drum_note 11, 2
	drum_note 5, 1
	drum_note 11, 1
	drum_note 6, 2
	sound_call .phrase1
	sound_call .phrase4
	drum_note 1, 3
	drum_note 3, 3
	drum_note 11, 3
	drum_note 3, 3
	drum_note 3, 3
	drum_note 3, 3
	drum_note 3, 3
	drum_note 11, 3
	drum_note 11, 2
	drum_note 6, 1
	drum_note 11, 1
	drum_note 6, 2
	drum_note 2, 2
	drum_note 5, 1
	drum_note 11, 1
	drum_note 6, 2
	sound_call .phrase3
	sound_call .phrase5
	drum_note 11, 3
	drum_note 11, 6
	drum_note 11, 3
	sound_call .phrase3
	sound_call .phrase5
	drum_note 11, 3
	drum_note 11, 3
	drum_note 3, 3
	sound_call .phrase2
	drum_note 3, 3
	drum_note 12, 3
	drum_note 3, 3
	drum_note 11, 3
	drum_note 11, 3
	drum_note 11, 3
	drum_note 11, 3
	drum_note 5, 3
	sound_call .phrase2
	drum_note 3, 3
	drum_note 12, 3
	drum_note 3, 3
	drum_note 11, 3
	drum_note 11, 3
	drum_note 11, 2
	drum_note 5, 1
	drum_note 11, 1
	drum_note 5, 2
	drum_note 3, 2
	drum_note 5, 1
	drum_note 11, 1
	drum_note 6, 2
	sound_jump .loop

.phrase1:
	drum_note 11, 3
	drum_note 5, 3
	drum_note 5, 3
	drum_note 3, 3
	drum_note 2, 3
	drum_note 5, 3
	drum_note 11, 3
	drum_note 3, 3
	drum_note 7, 3
	drum_note 3, 3
	drum_note 2, 3
	drum_note 4, 3
	drum_note 3, 3
	drum_note 3, 3
	drum_note 1, 3
	drum_note 3, 3
	drum_note 2, 3
	drum_note 5, 3
	drum_note 3, 3
	drum_note 11, 3
	drum_note 1, 3
	drum_note 3, 3
	drum_note 11, 3
	drum_note 3, 3
	drum_note 12, 3
	drum_note 3, 3
	drum_note 11, 3
	drum_note 11, 3
	drum_note 11, 3
	drum_note 11, 3
	drum_note 7, 3
	drum_note 11, 3
	drum_note 11, 3
	drum_note 5, 3
	drum_note 5, 3
	drum_note 3, 3
	drum_note 2, 3
	drum_note 5, 3
	drum_note 11, 3
	drum_note 3, 3
	sound_ret

.phrase2:
	drum_note 11, 3
	drum_note 11, 3
	drum_note 5, 3
	drum_note 5, 3
	drum_note 3, 3
	drum_note 2, 3
	drum_note 5, 3
	drum_note 11, 3
	drum_note 5, 3
	drum_note 12, 3
	drum_note 3, 3
	drum_note 2, 3
	drum_note 5, 3
	drum_note 3, 3
	drum_note 3, 3
	drum_note 1, 3
	drum_note 3, 3
	drum_note 2, 3
	drum_note 5, 3
	drum_note 3, 3
	drum_note 11, 3
	drum_note 12, 3
	drum_note 3, 3
	drum_note 11, 3
	sound_ret

.phrase3:
	drum_note 11, 9
	drum_note 3, 3
	drum_note 2, 6
	drum_note 11, 6
	drum_note 12, 3
	drum_note 3, 3
	drum_note 2, 6
	drum_note 3, 3
	drum_note 3, 3
	drum_note 1, 3
	drum_note 3, 3
	drum_note 2, 6
	drum_note 3, 3
	drum_note 11, 3
	drum_note 12, 3
	drum_note 3, 3
	sound_ret

.phrase4:
	drum_note 7, 3
	drum_note 3, 3
	drum_note 2, 3
	drum_note 4, 3
	drum_note 3, 3
	drum_note 3, 3
	drum_note 1, 3
	drum_note 3, 3
	drum_note 2, 3
	drum_note 5, 3
	drum_note 3, 3
	drum_note 11, 3
	sound_ret

.phrase5:
	drum_note 11, 3
	drum_note 3, 3
	drum_note 12, 3
	drum_note 3, 3
	drum_note 11, 3
	drum_note 11, 3
	sound_ret
