; Pokémon Snap — Young Photographer
; Music by Ikuko Mimori

Music_SnapYoungPhotographer:
	channel_count 4
	channel 1, Music_SnapYoungPhotographer_Ch1
	channel 2, Music_SnapYoungPhotographer_Ch2
	channel 3, Music_SnapYoungPhotographer_Ch3
	channel 4, Music_SnapYoungPhotographer_Ch4

Music_SnapYoungPhotographer_Ch1:
	tempo 159
	volume 7, 7
	vibrato 14, 1, 4
	duty_cycle 2
	note_type 4, 5, 2
	sound_call .phrase1
	sound_call .phrase2
.loop:
	duty_cycle 2
	note_type 4, 5, 2
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase1
	sound_call .phrase2
	sound_jump .loop

.phrase1:
	octave 3
	note A_, 4
	rest 2
	octave 4
	note C#, 4
	rest 2
	note D_, 4
	rest 2
	note E_, 4
	rest 2
	note F#, 4
	rest 2
	note D_, 4
	rest 2
	note C#, 4
	rest 2
	note E_, 4
	rest 2
	octave 3
	note A_, 4
	rest 2
	octave 4
	note C#, 4
	rest 2
	note D_, 4
	rest 2
	note E_, 4
	rest 2
	note F#, 4
	rest 2
	note D_, 4
	rest 2
	note C#, 4
	rest 2
	note E_, 4
	rest 2
	octave 3
	note A_, 4
	rest 2
	octave 4
	note C#, 4
	rest 2
	note D_, 4
	rest 2
	note E_, 4
	rest 2
	note F#, 4
	rest 2
	note D_, 4
	rest 2
	note C#, 4
	rest 2
	note E_, 4
	rest 2
	octave 3
	note A_, 4
	rest 2
	octave 4
	note E_, 4
	rest 2
	note D_, 4
	rest 2
	note E_, 4
	rest 2
	sound_ret

.phrase2:
	note F_, 4
	rest 2
	note E_, 4
	rest 2
	note D_, 4
	rest 2
	note F_, 4
	rest 2
	sound_ret

Music_SnapYoungPhotographer_Ch2:
	duty_cycle 2
	sound_call .phrase1
.loop:
	duty_cycle 2
	octave 2
	note_type 12, 3, 0
	note A_, 16
	note B_, 16
	octave 3
	note C#, 16
	note_type 8, 3, 0
	note D_, 12
	note E_, 12
	sound_call .phrase1
	note_type 12, 3, 0
	note A_, 16
	note G_, 16
	note F#, 16
	note_type 8, 3, 0
	note F_, 12
	note G_, 12
	sound_jump .loop

.phrase1:
	octave 2
	note_type 12, 3, 0
	note A_, 16
	note G_, 16
	note F#, 16
	note_type 8, 3, 0
	note F_, 12
	note G_, 12
	sound_ret

Music_SnapYoungPhotographer_Ch3:
	note_type 4, 1, 0
.repeat1:
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	sound_loop 2, .repeat1
.loop:
	note_type 4, 1, 13
	octave 1
	note A_, 12
	rest 6
	note A_, 3
	note A_, 9
	rest 16
	rest 2
	note G_, 12
	rest 6
	note G_, 3
	note G_, 9
	rest 16
	rest 2
	note F#, 12
	rest 6
	note F#, 3
	note F#, 9
	rest 16
	rest 2
	note F_, 12
	rest 6
	note G_, 3
	note F_, 3
	note G_, 12
	rest 6
	note A_, 3
	note B_, 3
	sound_call .phrase1
	note G_, 3
	note E_, 3
	sound_call .phrase1
	note B_, 3
	octave 2
	note C#, 3
	note D_, 10
	rest 2
	note C#, 9
	note D_, 9
	rest 9
	note D_, 3
	note C#, 3
	octave 1
	note B_, 3
	note A#, 9
	note F_, 9
	note A_, 9
	note F_, 9
	note G_, 6
	note F_, 3
	note E_, 1
	note D#, 1
	note D_, 1
	note_type 12, 1, 13
	note A_, 14
	note_type 4, 1, 13
	rest 6
	octave 2
	note_type 12, 1, 13
	note C#, 14
	note_type 4, 1, 13
	rest 6
	note_type 12, 1, 13
	note D_, 14
	note_type 4, 1, 13
	rest 6
	octave 1
	note_type 12, 1, 13
	note A#, 12
	note_type 4, 1, 13
	rest 12
	sound_jump .loop

.phrase1:
	note A_, 10
	rest 2
	octave 2
	note C#, 9
	octave 1
	note A_, 9
	rest 9
	note A_, 3
	sound_ret

Music_SnapYoungPhotographer_Ch4:
	toggle_noise 7
	drum_speed 4
	sound_call .phrase1
	drum_note 4, 2
	drum_note 4, 2
.loop:
	sound_call .phrase2
	sound_call .phrase3
	drum_note 1, 6
	drum_note 2, 3
	drum_note 2, 3
	drum_note 12, 3
	drum_note 2, 3
	sound_call .phrase2
	sound_call .phrase3
	drum_note 1, 6
	drum_note 2, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 4, 2
	drum_note 2, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 4, 2
	sound_call .phrase1
	drum_note 4, 2
	drum_note 4, 2
	sound_jump .loop

.phrase1:
	drum_note 12, 6
	drum_note 1, 16
	rest 2
	drum_note 2, 16
	rest 2
	drum_note 1, 6
	drum_note 12, 16
	rest 8
	drum_note 2, 16
	rest 2
	drum_note 1, 6
	drum_note 12, 6
	drum_note 1, 16
	rest 2
	drum_note 2, 16
	rest 2
	drum_note 1, 6
	drum_note 12, 16
	rest 8
	drum_note 2, 12
	drum_note 2, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 2, 2
	sound_ret

.phrase2:
	drum_note 12, 6
	drum_note 4, 4
	drum_note 1, 2
	drum_note 2, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 1, 6
	drum_note 2, 6
	drum_note 4, 4
	drum_note 1, 2
	drum_note 12, 6
	drum_note 4, 4
	drum_note 1, 2
	drum_note 2, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 1, 6
	drum_note 2, 6
	drum_note 12, 4
	drum_note 2, 2
	drum_note 12, 6
	drum_note 4, 4
	drum_note 1, 2
	drum_note 2, 6
	sound_ret

.phrase3:
	drum_note 4, 6
	drum_note 12, 6
	drum_note 1, 6
	drum_note 2, 6
	drum_note 4, 4
	drum_note 1, 2
	drum_note 12, 6
	drum_note 4, 4
	drum_note 1, 2
	drum_note 2, 6
	drum_note 4, 6
	drum_note 12, 6
	sound_ret
