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
	vibrato 10, 2, 4
	duty_cycle 2
	note_type 4, 8, 3
	sound_call .phrase1
	sound_call .phrase2
.loop:
	duty_cycle 2
	note_type 4, 8, 3
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase1
	sound_call .phrase2
	sound_jump .loop

.phrase1:
	octave 3
	note A_, 3
	rest 3
	octave 4
	note C#, 3
	rest 3
	note D_, 3
	rest 3
	note E_, 3
	rest 3
	note F#, 3
	rest 3
	note D_, 3
	rest 3
	note C#, 3
	rest 3
	note E_, 3
	rest 3
	octave 3
	note A_, 3
	rest 3
	octave 4
	note C#, 3
	rest 3
	note D_, 3
	rest 3
	note E_, 3
	rest 3
	note F#, 3
	rest 3
	note D_, 3
	rest 3
	note C#, 3
	rest 3
	note E_, 3
	rest 3
	octave 3
	note A_, 3
	rest 3
	octave 4
	note C#, 3
	rest 3
	note D_, 3
	rest 3
	note E_, 3
	rest 3
	note F#, 3
	rest 3
	note D_, 3
	rest 3
	note C#, 3
	rest 3
	note E_, 3
	rest 3
	octave 3
	note A_, 3
	rest 3
	octave 4
	note E_, 3
	rest 3
	note D_, 3
	rest 3
	note E_, 3
	rest 3
	sound_ret

.phrase2:
	note F_, 3
	rest 3
	note E_, 3
	rest 3
	note D_, 3
	rest 3
	note F_, 3
	rest 3
	sound_ret

Music_SnapYoungPhotographer_Ch2:
	vibrato 10, 2, 4
	duty_cycle 2
	sound_call .phrase1
.loop:
	duty_cycle 2
	octave 2
	note_type 12, 6, 3
	note A_, 16
	note B_, 16
	octave 3
	note C#, 16
	note_type 8, 6, 3
	note D_, 12
	note E_, 12
	sound_call .phrase1
	note_type 12, 6, 3
	note A_, 16
	note G_, 16
	note F#, 16
	note_type 8, 6, 3
	note F_, 12
	note G_, 12
	sound_jump .loop

.phrase1:
	octave 2
	note_type 12, 6, 3
	note A_, 16
	note G_, 16
	note F#, 16
	note_type 8, 6, 3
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
	note_type 4, 1, 4
	octave 1
	note A_, 12
	rest 6
	note A_, 2
	rest 1
	note A_, 3
	rest 16
	rest 8
	note G_, 12
	rest 6
	note G_, 2
	rest 1
	note G_, 3
	rest 16
	rest 8
	note F#, 12
	rest 6
	note F#, 2
	rest 1
	note F#, 3
	rest 16
	rest 8
	note F_, 12
	rest 6
	note G_, 2
	rest 1
	note F_, 3
	note G_, 12
	rest 6
	note A_, 2
	rest 1
	note B_, 2
	sound_call .phrase1
	rest 15
	note A_, 3
	note G_, 3
	note E_, 2
	sound_call .phrase1
	rest 15
	note A_, 3
	note B_, 3
	octave 2
	note C#, 2
	rest 1
	note D_, 10
	rest 2
	note C#, 8
	rest 1
	note D_, 3
	rest 15
	note D_, 3
	note C#, 3
	octave 1
	note B_, 2
	rest 1
	note A#, 8
	rest 1
	note F_, 8
	rest 1
	note A_, 8
	rest 1
	note F_, 8
	rest 1
	note G_, 5
	rest 1
	note F_, 3
	note E_, 1
	note D#, 1
	note D_, 1
	note_type 12, 1, 4
	note A_, 14
	note_type 4, 1, 4
	rest 6
	octave 2
	note_type 12, 1, 4
	note C#, 14
	note_type 4, 1, 4
	rest 6
	note_type 12, 1, 4
	note D_, 14
	note_type 4, 1, 4
	rest 6
	octave 1
	note_type 12, 1, 4
	note A#, 12
	note_type 4, 1, 4
	rest 12
	sound_jump .loop

.phrase1:
	rest 1
	note A_, 10
	rest 2
	octave 2
	note C#, 8
	rest 1
	octave 1
	note A_, 3
	sound_ret

Music_SnapYoungPhotographer_Ch4:
	toggle_noise 7
	drum_speed 4
	sound_call .phrase1
	drum_note 4, 2
	drum_note 4, 2
.loop:
	sound_call .phrase3
	drum_note 5, 4
	drum_note 1, 2
	sound_call .phrase3
	drum_note 12, 4
	drum_note 2, 2
	sound_call .phrase3
	drum_note 4, 4
	drum_note 1, 2
	drum_note 12, 6
	drum_note 4, 4
	drum_note 1, 2
	drum_note 2, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 1, 6
	drum_note 2, 3
	drum_note 2, 3
	drum_note 12, 3
	drum_note 2, 3
	sound_call .phrase2
	drum_note 1, 6
	drum_note 2, 6
	drum_note 12, 4
	drum_note 2, 2
	sound_call .phrase2
	drum_note 1, 6
	drum_note 2, 2
	drum_note 5, 1
	drum_note 2, 1
	drum_note 5, 2
	drum_note 2, 2
	drum_note 5, 1
	drum_note 2, 1
	drum_note 5, 2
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
	drum_note 5, 4
	drum_note 1, 2
	drum_note 2, 6
	drum_note 5, 6
	drum_note 12, 6
	drum_note 1, 6
	drum_note 2, 6
	drum_note 5, 4
	drum_note 1, 2
	drum_note 12, 6
	drum_note 5, 4
	drum_note 1, 2
	drum_note 2, 6
	drum_note 5, 6
	drum_note 12, 6
	sound_ret

.phrase3:
	drum_note 12, 6
	drum_note 4, 4
	drum_note 1, 2
	drum_note 2, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 1, 6
	drum_note 2, 6
	sound_ret
