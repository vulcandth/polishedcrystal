; Pokémon Snap — Cave
; Music by Ikuko Mimori

Music_SnapCave:
	channel_count 4
	channel 1, Music_SnapCave_Ch1
	channel 2, Music_SnapCave_Ch2
	channel 3, Music_SnapCave_Ch3
	channel 4, Music_SnapCave_Ch4

Music_SnapCave_Ch1:
	tempo 187
	volume 7, 7
.loop:
	duty_cycle 2
	octave 4
	note_type 12, 4, 0
	note C#, 16
	octave 3
	note B_, 16
	sound_call .phrase1
	rest 1
	note_type 12, 4, 0
	note B_, 16
	note G#, 16
	sound_call .phrase1
	rest 1
	volume_envelope 6, 4
	note D#, 12
	note G#, 12
	note A#, 12
	note B_, 12
	octave 4
	note D_, 16
	note D_, 7
	rest 1
	note C#, 12
	octave 3
	note B_, 12
	note C#, 12
	note F#, 12
	note G#, 12
	note A#, 12
	note D#, 16
	note D#, 7
	rest 1
	note G_, 12
	note B_, 12
	note A#, 12
	note G#, 12
	note G_, 12
	note G#, 12
	note F#, 12
	note F_, 12
	note D#, 12
	note F_, 12
	note_type 8, 6, 4
	note F#, 9
	note_type 4, 6, 4
	rest 6
	note_type 8, 6, 4
	note F_, 9
	note_type 4, 6, 4
	rest 6
	note_type 8, 6, 4
	note E_, 9
	note_type 4, 6, 4
	rest 6
	note_type 8, 6, 4
	note C#, 9
	note_type 4, 6, 4
	rest 6
	sound_jump .loop

.phrase1:
	note A#, 16
	note A_, 16
	note G#, 16
	note F_, 16
	note A#, 16
	note G#, 12
	note_type 4, 4, 0
	note A#, 11
	sound_ret

Music_SnapCave_Ch2:
.loop:
	duty_cycle 2
	note_type 4, 5, 2
	octave 3
.repeat1:
	note B_, 4
	note F_, 4
	note C#, 4
	note A#, 4
	note F_, 4
	note C#, 4
	note G#, 4
	note F_, 4
	note C#, 4
	note A#, 4
	note F_, 4
	note C#, 4
	sound_loop 2, .repeat1
	note F#, 4
	sound_call .phrase5
	octave 3
	note D#, 4
	sound_call .phrase5
	octave 3
	note F#, 4
	octave 2
	note B_, 4
	note A_, 4
	octave 3
	note F_, 4
	octave 2
	note B_, 4
	note A_, 4
	octave 3
	note D#, 4
	octave 2
	note B_, 4
	note A_, 4
	octave 3
	note C#, 4
	octave 2
	note B_, 4
	note A_, 4
	sound_call .phrase1
	octave 3
	sound_call .phrase2
	note C#, 4
	octave 2
	note A#, 4
	octave 3
	note G#, 4
	note C#, 4
	octave 2
	note A#, 4
	octave 3
	note F#, 4
	sound_call .phrase5
	octave 3
	note F#, 4
	note C#, 4
	octave 2
	note A#, 4
	octave 1
	note G#, 4
	sound_call .phrase3
	note F_, 4
	note C#, 4
	octave 1
	note B_, 4
	sound_call .phrase3
	note F_, 4
	note C#, 4
	octave 1
	note A#, 4
	octave 2
	note C#, 4
	note F#, 4
	note A#, 4
	octave 3
	note C#, 4
	note F#, 4
	note A#, 4
	note F#, 4
	note C#, 4
	octave 2
	note A#, 4
	note F#, 4
	note C#, 4
	octave 1
	note B_, 4
	octave 2
	note D#, 4
	note A_, 4
	note B_, 4
	octave 3
	note D#, 4
	note A_, 4
	note B_, 4
	note A_, 4
	note D#, 4
	octave 2
	note B_, 4
	note A_, 4
	note D#, 4
	sound_call .phrase1
	octave 3
	sound_call .phrase2
	note C#, 4
	octave 2
	note A#, 4
	octave 3
	note A#, 4
	note E_, 4
	note C#, 4
	note G#, 4
	note E_, 4
	note C#, 4
	note G_, 4
	note E_, 4
	note C#, 4
	note G#, 4
	note E_, 4
	note C#, 4
.repeat2:
	octave 4
	note D#, 6
	octave 3
	note B_, 6
	note G#, 6
	note B_, 6
	sound_loop 2, .repeat2
	octave 4
.repeat3:
	note F_, 6
	note D_, 6
	octave 3
	note B_, 6
	octave 4
	note D_, 6
	sound_loop 2, .repeat3
.repeat4:
	note F#, 6
	note C#, 6
	octave 3
	note A#, 6
	octave 4
	note C#, 6
	sound_loop 2, .repeat4
	note G_, 6
	note D#, 6
	octave 3
	note A#, 6
	octave 4
	note D#, 6
	note G_, 6
	note D#, 6
	octave 3
	note A#, 6
	note G_, 6
	octave 4
	sound_call .phrase6
	note G#, 4
	octave 4
	sound_call .phrase6
	sound_call .phrase7
	octave 3
	note B_, 4
	sound_call .phrase7
	octave 3
	note B_, 4
	note G#, 4
	sound_call .phrase4
	octave 3
	note A#, 4
	note F#, 4
	sound_call .phrase4
	octave 3
	note A#, 4
	note F#, 4
	octave 4
	note C#, 4
	octave 3
	note A#, 4
	note F#, 4
	note A#, 4
	note F#, 4
	note C#, 4
	sound_jump .loop

.phrase1:
	octave 3
	note D#, 4
	octave 2
	note B_, 4
	note G#, 4
	octave 3
	note E_, 4
	octave 2
	note B_, 4
	note G#, 4
	octave 3
	note F_, 4
	octave 2
	note B_, 4
	note G#, 4
	octave 3
	note F#, 4
	octave 2
	note B_, 4
	note G#, 4
	octave 3
	note F_, 4
	note C_, 4
	octave 2
	note A_, 4
	octave 3
	note F#, 4
	note C_, 4
	octave 2
	note A_, 4
	octave 3
	note G#, 4
	note C_, 4
	octave 2
	note A_, 4
	octave 3
	note F#, 4
	note C_, 4
	octave 2
	note A_, 4
	sound_ret

.phrase2:
	note F_, 4
	note C#, 4
	octave 2
	note A#, 4
	octave 3
	note F#, 4
	note C#, 4
	octave 2
	note A#, 4
	octave 3
	note G#, 4
	note C#, 4
	octave 2
	note A#, 4
	octave 3
	note A#, 4
	sound_ret

.phrase3:
	octave 2
	note C#, 4
	note F_, 4
	note B_, 4
	octave 3
	note C#, 4
	note F_, 4
	note B_, 4
	note F_, 4
	note C#, 4
	octave 2
	note B_, 4
	sound_ret

.phrase4:
	octave 4
	note C#, 4
	octave 3
	note A#, 4
	note F#, 4
	octave 4
	note C#, 4
	octave 3
	note A#, 4
	note F#, 4
	octave 4
	note C#, 4
	sound_ret

.phrase5:
	note C#, 4
	octave 2
	note A#, 4
	octave 3
	note F_, 4
	note C#, 4
	octave 2
	note A#, 4
	sound_ret

.phrase6:
	note D#, 4
	octave 3
	note B_, 4
	note G#, 4
	octave 4
	note D#, 4
	octave 3
	note B_, 4
	sound_ret

.phrase7:
	note G#, 4
	octave 4
	note C#, 4
	octave 3
	note B_, 4
	note G#, 4
	octave 4
	note C#, 4
	sound_ret

Music_SnapCave_Ch3:
.loop:
	note_type 4, 1, 13
	octave 2
	note C#, 9
	note_type 8, 1, 13
	note C#, 11
	note_type 4, 1, 13
	rest 16
	sound_call .phrase1
	rest 1
	note D#, 11
	rest 7
	note_type 8, 1, 13
	note D#, 9
	note_type 4, 1, 13
	rest 12
	note D_, 9
	note_type 8, 1, 13
	note D_, 11
	note_type 4, 1, 13
	rest 16
	sound_call .phrase1
	rest 1
	note C#, 12
	rest 6
	note C#, 6
	note_type 8, 1, 13
	note F#, 10
	note_type 4, 1, 13
	rest 4
	note G#, 9
	note G#, 12
	rest 3
	note C#, 10
	rest 2
	note F_, 10
	rest 2
	note C#, 11
	rest 7
	note C#, 6
	note F_, 10
	rest 2
	note C#, 10
	sound_call .phrase2
	note D#, 11
	rest 7
	note D#, 6
	note F_, 10
	rest 2
	note C#, 10
	rest 2
	note D#, 9
	note D#, 12
	rest 3
	note F_, 11
	rest 1
	note F#, 11
	rest 1
	note F_, 11
	rest 7
	note F_, 6
	note C#, 10
	rest 2
	note F_, 10
	sound_call .phrase2
	note E_, 11
	rest 1
	note F#, 11
	rest 1
	note G#, 11
	rest 1
	note E_, 10
	rest 2
	note D#, 16
	note D#, 1
	rest 7
	note G#, 16
	note G#, 1
	rest 7
	note F_, 16
	note F_, 1
	rest 7
	note C#, 10
	rest 2
	note D_, 10
	rest 2
	note_type 8, 1, 13
	note F#, 11
	note_type 4, 1, 13
	rest 2
	note_type 8, 1, 13
	note C#, 11
	note_type 4, 1, 13
	rest 2
	note D#, 10
	rest 2
	note F_, 10
	rest 2
	note G_, 10
	rest 2
	note D#, 10
	rest 2
	octave 1
	note_type 8, 1, 13
	note B_, 11
	note_type 4, 1, 13
	rest 2
	octave 2
	note_type 8, 1, 13
	note G_, 11
	note_type 4, 1, 13
	rest 2
	note_type 8, 1, 13
	note C#, 11
	note_type 4, 1, 13
	rest 2
	note F_, 10
	rest 2
	note C#, 10
	rest 2
	note_type 8, 1, 13
	note F#, 11
	note_type 4, 1, 13
	rest 2
	note_type 8, 1, 13
	note C#, 11
	note_type 4, 1, 13
	rest 2
	note_type 8, 1, 13
	note F#, 11
	note_type 4, 1, 13
	rest 2
	note G#, 10
	rest 2
	note A#, 10
	rest 2
	sound_jump .loop

.phrase1:
	rest 1
	note F_, 11
	rest 7
	note_type 8, 1, 13
	note F_, 9
	note_type 4, 1, 13
	rest 12
	note F#, 9
	note_type 8, 1, 13
	note F#, 11
	note_type 4, 1, 13
	rest 16
	sound_ret

.phrase2:
	rest 2
	note F#, 9
	note F#, 12
	rest 3
	note C#, 10
	rest 2
	note F#, 10
	rest 2
	sound_ret

Music_SnapCave_Ch4:
	toggle_noise 7
	drum_speed 4
.loop:
	drum_note 1, 9
	drum_note 1, 7
	drum_note 7, 16
	rest 16
	drum_note 1, 16
	rest 2
	drum_note 1, 16
	rest 14
	drum_note 1, 8
	drum_note 1, 8
	drum_note 7, 16
	rest 16
	drum_note 1, 16
	rest 2
	drum_note 1, 16
	rest 14
	drum_note 1, 9
	drum_note 1, 7
	drum_note 7, 16
	rest 16
	drum_note 1, 16
	rest 2
	drum_note 1, 6
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 1
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 1
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 1
	drum_note 7, 1
	drum_note 7, 2
	drum_note 1, 8
	drum_note 1, 16
	rest 16
	rest 8
	drum_note 1, 6
	drum_note 7, 6
	drum_note 7, 6
	drum_note 1, 12
	drum_note 7, 6
	drum_note 12, 4
	drum_note 7, 8
	drum_note 1, 6
	drum_note 4, 3
	drum_note 1, 9
	sound_call .phrase2
	drum_note 7, 6
	drum_note 1, 6
	drum_note 4, 2
	drum_note 1, 1
	drum_note 7, 9
	sound_call .phrase2
	drum_note 7, 6
	drum_note 1, 6
	drum_note 4, 3
	drum_note 1, 7
	drum_note 7, 8
	drum_note 7, 8
	drum_note 7, 7
	drum_note 7, 3
	drum_note 4, 6
	drum_note 1, 6
	drum_note 4, 6
	drum_note 7, 3
	drum_note 7, 3
	drum_note 1, 3
	drum_note 7, 15
	drum_note 7, 3
	drum_note 7, 3
	drum_note 4, 3
	drum_note 7, 3
	drum_note 1, 3
	drum_note 7, 3
	drum_note 4, 2
	drum_note 1, 7
	drum_note 7, 3
	drum_note 7, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 9
	drum_note 7, 6
	drum_note 1, 3
	drum_note 7, 3
	drum_note 4, 9
	drum_note 7, 3
	drum_note 10, 6
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 3
	drum_note 7, 3
	drum_note 7, 4
	drum_note 7, 4
	drum_note 7, 4
	sound_call .phrase1
	drum_note 1, 6
	drum_note 1, 8
	drum_note 1, 10
	drum_note 7, 6
	drum_note 2, 16
	rest 8
	sound_call .phrase1
	drum_note 1, 6
	drum_note 1, 8
	drum_note 1, 10
	drum_note 7, 6
	drum_note 2, 12
	drum_note 12, 12
	sound_jump .loop

.phrase1:
	drum_note 1, 6
	drum_note 4, 12
	drum_note 7, 6
	drum_note 2, 16
	rest 2
	drum_note 1, 6
	drum_note 1, 8
	drum_note 1, 10
	drum_note 7, 6
	drum_note 2, 16
	rest 8
	drum_note 1, 6
	drum_note 4, 12
	drum_note 7, 6
	drum_note 2, 16
	rest 2
	sound_ret

.phrase2:
	drum_note 7, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 9
	drum_note 7, 6
	drum_note 1, 6
	drum_note 4, 3
	drum_note 7, 9
	drum_note 1, 6
	drum_note 7, 6
	drum_note 4, 3
	drum_note 7, 9
	sound_ret
