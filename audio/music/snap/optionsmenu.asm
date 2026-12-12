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
	vibrato 14, 1, 4
	note_type 6, 8, 3
	rest 16
	rest 16
.loop:
	note_type 6, 8, 3
	rest 3
	duty_cycle 2
	volume_envelope 7, 4
	octave 4
	sound_call .phrase2
	volume_envelope 7, 4
	note G_, 1
	rest 3
	note F_, 1
	rest 3
	volume_envelope 6, 4
	note F_, 1
	rest 16
	rest 7
	volume_envelope 7, 4
	sound_call .phrase2
	volume_envelope 7, 4
	note G_, 1
	rest 3
	volume_envelope 6, 4
	note A_, 1
	rest 3
	volume_envelope 5, 4
	note A_, 1
	sound_call .phrase1
	rest 4
	volume_envelope 6, 6
	note G_, 3
	volume_envelope 7, 4
	note G_, 1
	rest 3
	note F_, 1
	rest 3
	volume_envelope 6, 4
	note F_, 1
	sound_call .phrase1
	rest 4
	volume_envelope 6, 6
	note E_, 3
	volume_envelope 7, 4
	note G_, 1
	rest 3
	volume_envelope 6, 4
	note A_, 1
	volume_envelope 6, 6
	note F_, 3
	volume_envelope 5, 4
	note A_, 1
	rest 4
	volume_envelope 6, 6
	note G_, 15
	rest 1
	volume_envelope 6, 4
	octave 3
	sound_call .phrase3
	note G_, 8
	note F_, 8
	sound_call .phrase3
	note B_, 8
	octave 4
	note C_, 8
	octave 3
	note_type 12, 6, 4
	note G_, 12
	note_type 6, 6, 4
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
	volume_envelope 6, 6
	note C_, 3
	volume_envelope 7, 4
	note E_, 1
	rest 3
	note F_, 1
	rest 3
	volume_envelope 6, 4
	note F_, 1
	rest 16
	sound_ret

.phrase2:
	note E_, 1
	rest 3
	note F_, 1
	rest 3
	volume_envelope 6, 4
	note F_, 1
	rest 16
	rest 7
	sound_ret

.phrase3:
	note E_, 8
	note F_, 8
	note G_, 8
	octave 4
	note C_, 8
	octave 3
	note B_, 8
	note A_, 8
	sound_ret

Music_SnapOptionsMenu_Ch2:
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
	duty_cycle 2
	octave 3
	note_type 12, 4, 0
	note G_, 16
	octave 4
	note D_, 16
	octave 3
	note G_, 16
	octave 4
	note_type 6, 4, 6
	note C_, 8
	note D_, 8
	note D_, 15
	rest 1
	note_type 12, 4, 0
	note C_, 16
	note D_, 16
	note E_, 16
	note F_, 16
	note_type 6, 4, 0
	note C_, 16
	note C_, 16
	note_type 12, 4, 0
	note C_, 16
	note_type 6, 4, 0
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
	note_type 6, 1, 13
	sound_call .phrase1
	octave 2
	note C_, 6
	rest 11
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
	sound_call .phrase2
	rest 1
	note C_, 7
	rest 1
	octave 1
	note A#, 6
	rest 1
	octave 2
	note C_, 6
	rest 11
	note C_, 7
	rest 1
	note D_, 6
	rest 1
	note C_, 6
	rest 11
	note C_, 7
	rest 1
	octave 1
	note A#, 6
	rest 1
	octave 2
	note C_, 6
	rest 15
	note C_, 4
	note E_, 4
	note C_, 4
	octave 1
	note G_, 6
	rest 2
	note B_, 6
	rest 2
	sound_call .phrase1
	sound_call .phrase2
	rest 1
	sound_jump .loop

.phrase1:
	octave 2
	note C_, 7
	rest 1
	octave 1
	note A#, 6
	rest 1
	octave 2
	note C_, 6
	rest 11
	note C_, 7
	rest 1
	octave 1
	note A#, 6
	rest 1
	octave 2
	note C_, 5
	note D_, 4
	note E_, 6
	rest 2
	note C_, 7
	rest 1
	octave 1
	note A#, 6
	rest 1
	sound_ret

.phrase2:
	octave 2
	note C_, 6
	rest 11
	note C_, 4
	note C_, 4
	octave 1
	note A#, 4
	octave 2
	note C_, 4
	note G_, 7
	rest 1
	note F_, 7
	sound_ret

Music_SnapOptionsMenu_Ch4:
	toggle_noise 7
	drum_speed 6
	drum_note 10, 8
	drum_note 1, 4
	drum_note 2, 4
	drum_note 12, 4
	drum_note 1, 4
	drum_note 12, 4
	drum_note 2, 4
.loop:
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
	sound_jump .loop

.phrase1:
	drum_note 12, 4
	drum_note 1, 4
	drum_note 2, 4
	drum_note 2, 3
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
	drum_note 2, 3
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
	drum_note 2, 3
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
	drum_note 4, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 2, 3
	drum_note 1, 1
	drum_note 2, 3
	drum_note 1, 1
	drum_note 4, 3
	drum_note 2, 1
	drum_note 12, 4
	drum_note 1, 4
	drum_note 2, 4
	drum_note 2, 3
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
	sound_ret

.phrase2:
	drum_note 1, 1
	drum_note 2, 4
	drum_note 2, 3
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
	drum_note 2, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 1, 3
	drum_note 1, 1
	drum_note 2, 3
	drum_note 1, 1
	drum_note 4, 3
	drum_note 1, 1
	drum_note 12, 4
	sound_ret

.phrase3:
	drum_note 4, 3
	drum_note 1, 1
	drum_note 2, 4
	drum_note 4, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 2, 3
	drum_note 1, 1
	drum_note 2, 3
	drum_note 2, 1
	drum_note 4, 3
	drum_note 2, 1
	sound_ret
