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
	vibrato 10, 2, 4
.loop:
	duty_cycle 2
	octave 4
	note_type 12, 6, 7
	note C#, 16
	octave 3
	note B_, 16
	sound_call .phrase1
	rest 1
	note_type 12, 6, 7
	note B_, 16
	note G#, 16
	sound_call .phrase1
	rest 1
	duty_cycle 1
	volume_envelope 10, 4
	octave 4
	note D#, 12
	note G#, 12
	note A#, 12
	note B_, 12
	octave 5
	note D_, 16
	note D_, 7
	rest 1
	volume_envelope 9, 4
	note C#, 12
	volume_envelope 10, 4
	octave 4
	note B_, 12
	note C#, 12
	note F#, 12
	note G#, 12
	note A#, 12
	volume_envelope 11, 4
	note D#, 16
	note D#, 7
	rest 1
	volume_envelope 10, 4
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
	note_type 8, 10, 4
	note F#, 9
	note_type 4, 10, 4
	rest 6
	note_type 8, 10, 4
	note F_, 9
	note_type 4, 10, 4
	rest 6
	note_type 8, 10, 4
	note E_, 9
	note_type 4, 10, 4
	rest 6
	note_type 8, 10, 4
	note C#, 9
	note_type 4, 10, 4
	rest 6
	sound_jump .loop

.phrase1:
	note A#, 16
	note A_, 16
	note G#, 16
	note F_, 16
	note A#, 16
	note G#, 12
	note_type 4, 6, 7
	note A#, 11
	sound_ret

Music_SnapCave_Ch2:
	vibrato 10, 2, 4
.loop:
	duty_cycle 2
	note_type 4, 6, 2
	octave 4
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
	sound_call .phrase7
	octave 4
	note D#, 4
	sound_call .phrase7
	octave 4
	note F#, 4
	octave 3
	note B_, 4
	note A_, 4
	octave 4
	note F_, 4
	octave 3
	note B_, 4
	note A_, 4
	octave 4
	note D#, 4
	octave 3
	note B_, 4
	note A_, 4
	octave 4
	note C#, 4
	octave 3
	note B_, 4
	note A_, 4
	sound_call .phrase1
	octave 4
	sound_call .phrase2
	note C#, 4
	octave 3
	note A#, 4
	octave 4
	note G#, 4
	note C#, 4
	octave 3
	note A#, 4
	octave 4
	note F#, 4
	sound_call .phrase7
	octave 4
	note F#, 4
	note C#, 4
	octave 3
	note A#, 4
	duty_cycle 1
	volume_envelope 7, 2
	octave 1
	note G#, 4
	volume_envelope 6, 2
	octave 2
	sound_call .phrase3
	volume_envelope 6, 2
	note F_, 4
	note C#, 4
	volume_envelope 7, 2
	octave 1
	note B_, 4
	volume_envelope 6, 2
	octave 2
	sound_call .phrase3
	volume_envelope 6, 2
	note F_, 4
	note C#, 4
	volume_envelope 7, 2
	octave 1
	note A#, 4
	volume_envelope 6, 2
	octave 2
	note C#, 4
	note F#, 4
	volume_envelope 7, 2
	note A#, 4
	volume_envelope 6, 2
	octave 3
	note C#, 4
	note F#, 4
	volume_envelope 7, 2
	note A#, 4
	volume_envelope 6, 2
	note F#, 4
	note C#, 4
	volume_envelope 7, 2
	octave 2
	note A#, 4
	volume_envelope 6, 2
	note F#, 4
	note C#, 4
	volume_envelope 7, 2
	octave 1
	note B_, 4
	volume_envelope 6, 2
	octave 2
	note D#, 4
	note A_, 4
	volume_envelope 7, 2
	note B_, 4
	volume_envelope 6, 2
	octave 3
	note D#, 4
	note A_, 4
	volume_envelope 7, 2
	note B_, 4
	volume_envelope 6, 2
	note A_, 4
	note D#, 4
	volume_envelope 7, 2
	octave 2
	note B_, 4
	volume_envelope 6, 2
	note A_, 4
	note D#, 4
	duty_cycle 2
	sound_call .phrase1
	octave 4
	sound_call .phrase2
	note C#, 4
	octave 3
	note A#, 4
	octave 4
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
	duty_cycle 1
	volume_envelope 6, 3
	note D#, 6
	octave 3
	note B_, 6
	note G#, 6
	note B_, 6
	octave 4
	note D#, 6
	octave 3
	note B_, 6
	note G#, 6
	note B_, 6
	octave 4
.repeat2:
	note F_, 6
	note D_, 6
	octave 3
	note B_, 6
	octave 4
	note D_, 6
	sound_loop 2, .repeat2
.repeat3:
	note F#, 6
	note C#, 6
	octave 3
	note A#, 6
	octave 4
	note C#, 6
	sound_loop 2, .repeat3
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
	sound_call .phrase5
	volume_envelope 6, 3
	octave 4
	sound_call .phrase5
	sound_call .phrase6
	volume_envelope 4, 3
	note G#, 4
	sound_call .phrase6
	volume_envelope 4, 3
	note G#, 4
	volume_envelope 6, 3
	sound_call .phrase4
	octave 3
	note A#, 4
	volume_envelope 4, 3
	note F#, 4
	volume_envelope 6, 3
	sound_call .phrase4
	octave 3
	note A#, 4
	volume_envelope 4, 3
	note F#, 4
	volume_envelope 6, 3
	octave 4
	note C#, 4
	volume_envelope 4, 3
	octave 3
	note A#, 4
	note F#, 4
	note A#, 4
	note F#, 4
	note C#, 4
	sound_jump .loop

.phrase1:
	octave 4
	note D#, 4
	octave 3
	note B_, 4
	note G#, 4
	octave 4
	note E_, 4
	octave 3
	note B_, 4
	note G#, 4
	octave 4
	note F_, 4
	octave 3
	note B_, 4
	note G#, 4
	octave 4
	note F#, 4
	octave 3
	note B_, 4
	note G#, 4
	octave 4
	note F_, 4
	note C_, 4
	octave 3
	note A_, 4
	octave 4
	note F#, 4
	note C_, 4
	octave 3
	note A_, 4
	octave 4
	note G#, 4
	note C_, 4
	octave 3
	note A_, 4
	octave 4
	note F#, 4
	note C_, 4
	octave 3
	note A_, 4
	sound_ret

.phrase2:
	note F_, 4
	note C#, 4
	octave 3
	note A#, 4
	octave 4
	note F#, 4
	note C#, 4
	octave 3
	note A#, 4
	octave 4
	note G#, 4
	note C#, 4
	octave 3
	note A#, 4
	octave 4
	note A#, 4
	sound_ret

.phrase3:
	note C#, 4
	note F_, 4
	volume_envelope 7, 2
	note B_, 4
	volume_envelope 6, 2
	octave 3
	note C#, 4
	note F_, 4
	volume_envelope 7, 2
	note B_, 4
	volume_envelope 6, 2
	note F_, 4
	note C#, 4
	volume_envelope 7, 2
	octave 2
	note B_, 4
	sound_ret

.phrase4:
	octave 4
	note C#, 4
	octave 3
	note A#, 4
	volume_envelope 4, 3
	note F#, 4
	volume_envelope 6, 3
	octave 4
	note C#, 4
	octave 3
	note A#, 4
	volume_envelope 4, 3
	note F#, 4
	volume_envelope 6, 3
	octave 4
	note C#, 4
	sound_ret

.phrase5:
	note D#, 4
	octave 3
	note B_, 4
	volume_envelope 4, 3
	note G#, 4
	volume_envelope 6, 3
	octave 4
	note D#, 4
	octave 3
	note B_, 4
	volume_envelope 4, 3
	note G#, 4
	sound_ret

.phrase6:
	volume_envelope 6, 3
	octave 4
	note C#, 4
	octave 3
	note B_, 4
	volume_envelope 4, 3
	note G#, 4
	volume_envelope 6, 3
	octave 4
	note C#, 4
	octave 3
	note B_, 4
	sound_ret

.phrase7:
	note C#, 4
	octave 3
	note A#, 4
	octave 4
	note F_, 4
	note C#, 4
	octave 3
	note A#, 4
	sound_ret

Music_SnapCave_Ch3:
.loop:
	note_type 4, 1, 1
	octave 2
	note C#, 8
	rest 1
	note_type 8, 1, 1
	note C#, 11
	note_type 4, 1, 1
	sound_call .phrase1
	note_type 4, 1, 1
	rest 16
	rest 1
	note D#, 11
	rest 7
	note_type 8, 1, 1
	note D#, 9
	note_type 4, 1, 1
	rest 12
	note D_, 8
	rest 1
	note_type 8, 1, 1
	note D_, 11
	note_type 4, 1, 1
	sound_call .phrase1
	note_type 4, 1, 1
	rest 16
	rest 1
	note C#, 12
	rest 6
	note C#, 5
	rest 1
	note_type 8, 1, 1
	note F#, 10
	note_type 4, 1, 1
	rest 4
	note G#, 7
	rest 2
	note G#, 12
	rest 3
	note C#, 10
	rest 2
	note F_, 10
	rest 2
	note C#, 11
	rest 7
	note C#, 5
	rest 1
	note F_, 10
	rest 2
	note C#, 10
	sound_call .phrase2
	rest 2
	note D#, 11
	rest 7
	note D#, 5
	rest 1
	note F_, 10
	rest 2
	note C#, 10
	rest 2
	note D#, 7
	rest 2
	note D#, 12
	rest 3
	note F_, 11
	rest 1
	note F#, 11
	rest 1
	note F_, 11
	rest 7
	note F_, 5
	rest 1
	note C#, 10
	rest 2
	note F_, 10
	sound_call .phrase2
	rest 2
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
	note_type 8, 1, 1
	note F#, 11
	note_type 4, 1, 1
	rest 2
	note_type 8, 1, 1
	note C#, 11
	note_type 4, 1, 1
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
	note_type 8, 1, 1
	note B_, 11
	note_type 4, 1, 1
	rest 2
	octave 2
	note_type 8, 1, 1
	note G_, 11
	note_type 4, 1, 1
	rest 2
	note_type 8, 1, 1
	note C#, 11
	note_type 4, 1, 1
	rest 2
	note F_, 10
	rest 2
	note C#, 10
	rest 2
	note_type 8, 1, 1
	note F#, 11
	note_type 4, 1, 1
	rest 2
	note_type 8, 1, 1
	note C#, 11
	note_type 4, 1, 1
	rest 2
	note_type 8, 1, 1
	note F#, 11
	note_type 4, 1, 1
	rest 2
	note G#, 10
	rest 2
	note A#, 10
	rest 2
	sound_jump .loop

.phrase1:
	rest 16
	rest 1
	note F_, 11
	rest 7
	note_type 8, 1, 1
	note F_, 9
	note_type 4, 1, 1
	rest 12
	note F#, 8
	rest 1
	note_type 8, 1, 1
	note F#, 11
	sound_ret

.phrase2:
	rest 2
	note F#, 7
	rest 2
	note F#, 12
	rest 3
	note C#, 10
	rest 2
	note F#, 10
	sound_ret

Music_SnapCave_Ch4:
	toggle_noise 7
	drum_speed 4
.loop:
	sound_call .phrase3
	drum_note 1, 16
	rest 2
	drum_note 1, 16
	rest 2
	drum_note 5, 12
	drum_note 1, 4
	drum_note 6, 4
	drum_note 1, 4
	drum_note 6, 4
	drum_note 7, 4
	drum_note 6, 16
	rest 12
	drum_note 1, 12
	drum_note 6, 2
	drum_note 6, 2
	drum_note 6, 2
	drum_note 1, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 4, 2
	drum_note 6, 4
	drum_note 6, 4
	drum_note 6, 4
	drum_note 6, 12
	sound_call .phrase3
	drum_note 1, 16
	rest 2
	drum_note 1, 6
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 1
	drum_note 7, 1
	drum_note 5, 1
	drum_note 7, 2
	drum_note 7, 1
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 1
	drum_note 7, 1
	drum_note 3, 2
	drum_note 1, 8
	drum_note 1, 16
	rest 16
	rest 8
	drum_note 1, 6
	drum_note 7, 6
	drum_note 7, 6
	drum_note 1, 6
	drum_note 6, 3
	drum_note 6, 3
	drum_note 7, 3
	drum_note 6, 3
	drum_note 12, 4
	drum_note 7, 4
	drum_note 6, 4
	drum_note 1, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 1, 3
	sound_call .phrase1
	drum_note 7, 3
	drum_note 6, 3
	drum_note 1, 3
	drum_note 6, 3
	drum_note 6, 2
	drum_note 1, 1
	drum_note 7, 3
	sound_call .phrase1
	drum_note 7, 3
	drum_note 6, 3
	drum_note 1, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 1, 3
	drum_note 6, 4
	drum_note 7, 4
	drum_note 6, 4
	drum_note 7, 4
	drum_note 6, 4
	drum_note 7, 4
	drum_note 6, 3
	drum_note 7, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 1, 3
	drum_note 6, 3
	drum_note 4, 3
	drum_note 6, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 1, 3
	drum_note 7, 3
	drum_note 6, 4
	drum_note 6, 4
	drum_note 6, 4
	drum_note 7, 2
	drum_note 4, 1
	drum_note 7, 1
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 1
	drum_note 7, 1
	drum_note 4, 2
	drum_note 1, 3
	drum_note 7, 3
	drum_note 6, 2
	drum_note 1, 1
	drum_note 6, 3
	drum_note 6, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 6, 3
	drum_note 7, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 7, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 7, 3
	drum_note 6, 3
	drum_note 1, 3
	drum_note 7, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 7, 3
	drum_note 10, 3
	drum_note 6, 3
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 3
	drum_note 7, 3
	drum_note 7, 4
	drum_note 7, 4
	drum_note 7, 4
	sound_call .phrase2
	drum_note 2, 12
	drum_note 6, 6
	drum_note 1, 6
	drum_note 1, 8
	drum_note 1, 10
	drum_note 3, 6
	drum_note 2, 12
	drum_note 6, 12
	sound_call .phrase2
	drum_note 2, 12
	drum_note 6, 6
	drum_note 1, 6
	drum_note 1, 8
	drum_note 1, 10
	drum_note 3, 6
	drum_note 2, 12
	drum_note 12, 12
	sound_jump .loop

.phrase1:
	drum_note 6, 6
	drum_note 7, 3
	drum_note 6, 3
	drum_note 7, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 7, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 7, 3
	drum_note 6, 3
	drum_note 1, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 7, 3
	drum_note 6, 6
	drum_note 1, 3
	drum_note 6, 3
	drum_note 7, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 7, 3
	drum_note 6, 3
	drum_note 6, 3
	sound_ret

.phrase2:
	drum_note 1, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 3, 6
	drum_note 2, 12
	drum_note 6, 6
	drum_note 1, 6
	drum_note 1, 8
	drum_note 1, 10
	drum_note 3, 6
	drum_note 2, 12
	drum_note 6, 12
	drum_note 1, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 3, 6
	sound_ret

.phrase3:
	drum_note 1, 4
	drum_note 6, 4
	drum_note 6, 1
	drum_note 1, 3
	drum_note 6, 4
	drum_note 7, 4
	drum_note 6, 16
	rest 12
	sound_ret
