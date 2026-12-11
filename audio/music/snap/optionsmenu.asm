; Pokémon Snap — Options Menu
; Music by Ikuko Mimori

Music_SnapOptionsMenu:
	channel_count 4
	channel 1, Music_SnapOptionsMenu_Ch1
	channel 2, Music_SnapOptionsMenu_Ch2
	channel 3, Music_SnapOptionsMenu_Ch3
	channel 4, Music_SnapOptionsMenu_Ch4

Music_SnapOptionsMenu_Ch1:
	tempo 191
	volume 7, 7
	vibrato 10, 2, 4
	note_type 6, 8, 3
	rest 16
	rest 16
.loop:
	note_type 6, 8, 3
	rest 3
	duty_cycle 2
	octave 4
	sound_call .phrase2
	rest 3
	note F_, 1
	rest 3
	note F_, 1
	rest 16
	rest 7
	sound_call .phrase2
	rest 3
	note A_, 1
	rest 3
	note A_, 1
	sound_call .phrase1
	volume_envelope 6, 7
	note G_, 3
	volume_envelope 8, 3
	note G_, 1
	rest 3
	note F_, 1
	rest 3
	note F_, 1
	sound_call .phrase1
	volume_envelope 6, 7
	note E_, 3
	volume_envelope 8, 3
	note G_, 1
	rest 3
	note A_, 1
	volume_envelope 6, 7
	note F_, 3
	volume_envelope 8, 3
	note A_, 1
	rest 4
	volume_envelope 6, 7
	note G_, 15
	rest 1
	duty_cycle 1
	volume_envelope 11, 4
	octave 3
	note E_, 8
	note F_, 8
	volume_envelope 10, 4
	note G_, 8
	octave 4
	note C_, 8
	volume_envelope 11, 4
	octave 3
	note B_, 8
	note A_, 8
	note G_, 8
	volume_envelope 10, 4
	note F_, 8
	volume_envelope 11, 4
	note E_, 8
	note F_, 8
	note G_, 8
	volume_envelope 10, 4
	octave 4
	note C_, 8
	volume_envelope 11, 4
	octave 3
	note B_, 8
	volume_envelope 10, 4
	note A_, 8
	volume_envelope 11, 4
	note B_, 8
	octave 4
	note C_, 8
	octave 3
	note_type 12, 10, 4
	note G_, 12
	note_type 6, 10, 4
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 8
	sound_jump .loop

.phrase1:
	rest 16
	rest 4
	volume_envelope 6, 7
	note C_, 3
	volume_envelope 8, 3
	note E_, 1
	rest 3
	note F_, 1
	rest 3
	note F_, 1
	rest 16
	rest 4
	sound_ret

.phrase2:
	note E_, 1
	rest 3
	note F_, 1
	rest 3
	note F_, 1
	rest 16
	rest 7
	note G_, 1
	sound_ret

Music_SnapOptionsMenu_Ch2:
	vibrato 10, 2, 4
	note_type 6, 8, 3
	rest 16
	rest 16
.loop:
	note_type 6, 8, 3
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	duty_cycle 1
	octave 3
	note_type 12, 4, 7
	note G_, 16
	octave 4
	note D_, 16
	octave 3
	note G_, 16
	octave 4
	note_type 6, 4, 7
	note C_, 8
	note D_, 8
	note D_, 15
	rest 1
	note_type 12, 4, 7
	note C_, 16
	note D_, 16
	note E_, 16
	note F_, 16
	note_type 6, 4, 7
	note C_, 16
	note C_, 16
	note_type 12, 4, 7
	note C_, 16
	note_type 6, 4, 7
	rest 16
	rest 16
	rest 16
	rest 16
	sound_jump .loop

Music_SnapOptionsMenu_Ch3:
	note_type 6, 1, 0
	rest 16
	rest 16
.loop:
	note_type 6, 1, 4
	octave 2
	sound_call .phrase2
	note C_, 7
	rest 1
	octave 1
	note A#, 5
	rest 2
	octave 2
	note C_, 2
	rest 3
	note D_, 2
	rest 2
	note E_, 5
	rest 3
	sound_call .phrase2
	note C_, 7
	rest 1
	octave 1
	note A#, 7
	rest 1
	note G_, 7
	rest 1
	note A#, 7
	rest 1
	sound_call .phrase1
	rest 1
	note F_, 7
	rest 1
	sound_call .phrase2
	note C_, 7
	rest 1
	note D_, 5
	rest 2
	note C_, 2
	rest 15
	note C_, 7
	rest 1
	octave 1
	note A#, 5
	rest 2
	octave 2
	note C_, 2
	rest 16
	rest 3
	note C_, 3
	rest 1
	note E_, 3
	rest 1
	note C_, 3
	rest 1
	octave 1
	note G_, 5
	rest 3
	note B_, 5
	rest 3
	sound_call .phrase1
	rest 1
	note F_, 7
	rest 1
	sound_jump .loop

.phrase1:
	octave 2
	note C_, 7
	rest 1
	octave 1
	note A#, 5
	rest 2
	octave 2
	note C_, 2
	rest 15
	note C_, 7
	rest 1
	octave 1
	note A#, 5
	rest 2
	octave 2
	note C_, 2
	rest 3
	note D_, 2
	rest 2
	note E_, 5
	rest 3
	note C_, 7
	rest 1
	octave 1
	note A#, 5
	rest 2
	octave 2
	note C_, 2
	rest 15
	note C_, 2
	rest 2
	note C_, 2
	rest 2
	octave 1
	note A#, 3
	rest 1
	octave 2
	note C_, 2
	rest 2
	note G_, 7
	sound_ret

.phrase2:
	note C_, 7
	rest 1
	octave 1
	note A#, 5
	rest 2
	octave 2
	note C_, 2
	rest 15
	sound_ret

Music_SnapOptionsMenu_Ch4:
	toggle_noise 7
	drum_speed 6
	drum_note 10, 8
	drum_note 1, 4
	drum_note 11, 4
	drum_note 12, 4
	drum_note 1, 4
	drum_note 12, 4
	drum_note 2, 4
.loop:
	sound_call .phrase1
	drum_note 2, 4
	drum_note 4, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 2, 3
	drum_note 1, 1
	drum_note 2, 3
	drum_note 1, 1
	drum_note 5, 3
	drum_note 2, 1
	sound_call .phrase1
	drum_note 2, 4
	drum_note 4, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 2, 3
	drum_note 1, 1
	drum_note 2, 3
	drum_note 2, 1
	sound_call .phrase2
	sound_call .phrase3
	drum_note 2, 3
	drum_note 1, 1
	sound_call .phrase2
	sound_call .phrase3
	drum_note 2, 3
	drum_note 2, 1
	drum_note 5, 3
	drum_note 2, 1
	sound_jump .loop

.phrase1:
	drum_note 12, 4
	drum_note 1, 4
	drum_note 2, 4
	drum_note 11, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 1, 3
	drum_note 1, 1
	drum_note 2, 3
	drum_note 1, 1
	drum_note 4, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 4, 3
	drum_note 1, 1
	drum_note 2, 4
	drum_note 11, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 1, 3
	drum_note 1, 1
	drum_note 2, 3
	drum_note 1, 1
	drum_note 4, 3
	drum_note 2, 1
	drum_note 12, 4
	drum_note 1, 4
	drum_note 2, 4
	drum_note 11, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 1, 3
	drum_note 1, 1
	drum_note 2, 3
	drum_note 1, 1
	drum_note 4, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 4, 3
	drum_note 1, 1
	sound_ret

.phrase2:
	drum_note 5, 3
	drum_note 2, 1
	drum_note 12, 4
	drum_note 1, 4
	drum_note 2, 4
	drum_note 11, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 1, 3
	drum_note 1, 1
	drum_note 2, 3
	drum_note 1, 1
	drum_note 5, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 5, 3
	drum_note 1, 1
	drum_note 2, 4
	drum_note 11, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 1, 3
	drum_note 1, 1
	drum_note 2, 3
	drum_note 1, 1
	drum_note 5, 3
	drum_note 2, 1
	drum_note 12, 4
	drum_note 1, 4
	drum_note 2, 4
	drum_note 11, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 1, 3
	drum_note 1, 1
	drum_note 2, 3
	drum_note 1, 1
	drum_note 5, 3
	drum_note 1, 1
	drum_note 12, 4
	sound_ret

.phrase3:
	drum_note 5, 3
	drum_note 1, 1
	drum_note 2, 4
	drum_note 5, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 2, 3
	drum_note 1, 1
	sound_ret
