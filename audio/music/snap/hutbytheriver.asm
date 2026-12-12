; Pokémon Snap — Hut by the River
; Music by Ikuko Mimori

Music_SnapHutByTheRiver:
	channel_count 4
	channel 1, Music_SnapHutByTheRiver_Ch1
	channel 2, Music_SnapHutByTheRiver_Ch2
	channel 3, Music_SnapHutByTheRiver_Ch3
	channel 4, Music_SnapHutByTheRiver_Ch4

Music_SnapHutByTheRiver_Ch1:
	tempo 159
	volume 7, 7
	vibrato 14, 1, 4
.loop:
	note_type 12, 8, 3
	rest 16
	rest 16
	rest 16
	rest 16
	duty_cycle 2
	volume_envelope 6, 2
	octave 4
	sound_call .phrase1
	volume_envelope 7, 7
	octave 4
	note E_, 6
	note F_, 6
	note G_, 16
	note C_, 4
	note E_, 6
	note F_, 6
	note G_, 12
	note E_, 4
	note C_, 4
	note D_, 6
	note G_, 16
	note G_, 7
	rest 3
	note D_, 6
	note G_, 16
	note G_, 7
	rest 3
	volume_envelope 6, 2
	sound_call .phrase1
	sound_jump .loop

.phrase1:
	note C_, 2
	note C_, 2
	volume_envelope 6, 4
	note E_, 4
	volume_envelope 6, 2
	note D_, 2
	volume_envelope 6, 4
	note G_, 4
	octave 3
	note G_, 8
	rest 10
	volume_envelope 6, 2
	octave 4
	note C_, 2
	note C_, 2
	volume_envelope 6, 4
	note E_, 4
	volume_envelope 6, 2
	note D_, 2
	volume_envelope 6, 4
	note G_, 4
	octave 3
	note G_, 8
	rest 10
	sound_ret

Music_SnapHutByTheRiver_Ch2:
.loop:
	duty_cycle 2
	note_type 12, 5, 2
	octave 2
	note C_, 2
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
	note E_, 2
	note C_, 2
	sound_call .phrase3
	note E_, 2
	note D_, 2
	sound_call .phrase4
	note F_, 2
	note D_, 2
	sound_call .phrase4
	note F_, 2
	sound_jump .loop

.phrase1:
	note E_, 2
	note G_, 2
	note B_, 2
	octave 3
	note C_, 2
	octave 2
	note B_, 2
	note G_, 2
	note E_, 2
	note C_, 2
	note E_, 2
	note G_, 2
	note B_, 2
	octave 3
	note C_, 2
	octave 2
	note B_, 2
	note G_, 2
	note E_, 2
	note D_, 2
	note F_, 2
	note A_, 2
	octave 3
	note C_, 2
	note D_, 2
	note C_, 2
	octave 2
	note A_, 2
	note F_, 2
	note D_, 2
	note F_, 2
	note A_, 2
	octave 3
	note C_, 2
	note D_, 2
	note C_, 2
	octave 2
	note A_, 2
	note F_, 2
	note C_, 2
	note E_, 2
	note G_, 2
	note B_, 2
	octave 3
	note C_, 2
	octave 2
	note B_, 2
	note G_, 2
	note E_, 2
	note C_, 2
	note E_, 2
	note G_, 2
	note B_, 2
	octave 3
	note C_, 2
	octave 2
	note B_, 2
	note G_, 2
	note E_, 2
	note D_, 2
	note F_, 2
	note A_, 2
	octave 3
	note C_, 2
	sound_ret

.phrase2:
	note D_, 2
	note C_, 2
	octave 2
	note A_, 2
	note F_, 2
	note D_, 2
	note F_, 2
	note A_, 2
	octave 3
	note C_, 2
	note D_, 2
	note C_, 2
	octave 2
	note A_, 2
	note F_, 2
	note C_, 2
	sound_ret

.phrase3:
	note E_, 2
	note G_, 2
	note B_, 2
	octave 3
	note C_, 2
	octave 2
	note B_, 2
	note G_, 2
	sound_ret

.phrase4:
	note F_, 2
	note A_, 2
	octave 3
	note C_, 2
	note D_, 2
	note C_, 2
	octave 2
	note A_, 2
	sound_ret

Music_SnapHutByTheRiver_Ch3:
.loop:
	note_type 12, 1, 0
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	volume_envelope 1, 13
	sound_call .phrase1
	note A#, 3
	rest 7
	sound_call .phrase1
	note A#, 3
	rest 7
	sound_call .phrase1
	note A#, 3
	rest 3
	note D_, 3
	rest 1
	sound_jump .loop

.phrase1:
	octave 2
	note C_, 4
	rest 2
	note C_, 3
	rest 7
	note C_, 4
	rest 2
	note C_, 3
	rest 7
	octave 1
	note A#, 4
	rest 2
	note A#, 3
	rest 7
	note A#, 4
	rest 2
	sound_ret

Music_SnapHutByTheRiver_Ch4:
	toggle_noise 7
	drum_speed 12
.loop:
.repeat2:
	drum_note 9, 6
	drum_note 12, 2
	drum_note 10, 4
	drum_note 4, 12
	drum_note 12, 4
	drum_note 12, 4
	drum_note 9, 6
	drum_note 12, 2
	drum_note 10, 4
	drum_note 4, 12
	drum_note 12, 4
	drum_note 12, 4
	sound_loop 2, .repeat2
.repeat1:
	drum_note 9, 4
	drum_note 2, 2
	drum_note 12, 2
	drum_note 10, 2
	drum_note 1, 2
	drum_note 2, 4
	drum_note 12, 4
	drum_note 2, 2
	drum_note 1, 2
	drum_note 12, 2
	drum_note 1, 2
	drum_note 2, 4
	drum_note 9, 4
	drum_note 2, 2
	drum_note 12, 2
	drum_note 10, 2
	drum_note 1, 2
	drum_note 2, 4
	drum_note 12, 4
	drum_note 2, 2
	drum_note 1, 2
	drum_note 12, 2
	drum_note 1, 2
	drum_note 2, 4
	sound_loop 3, .repeat1
	sound_jump .loop
