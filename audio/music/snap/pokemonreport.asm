; Pokémon Snap — Pokémon Report
; Music by Ikuko Mimori

Music_SnapPokemonReport:
	channel_count 4
	channel 1, Music_SnapPokemonReport_Ch1
	channel 2, Music_SnapPokemonReport_Ch2
	channel 3, Music_SnapPokemonReport_Ch3
	channel 4, Music_SnapPokemonReport_Ch4

Music_SnapPokemonReport_Ch1:
	tempo 159
	volume 7, 7
	duty_cycle 2
	note_type 6, 5, 2
	octave 4
	note D_, 2
	note D_, 2
	note D_, 2
	note E_, 4
	note F#, 4
	note E_, 2
	volume_envelope 5, 3
	note D_, 7
	rest 1
	octave 3
	note G_, 1
	note F#, 1
	note E_, 1
	note D_, 1
	note C_, 1
	octave 2
	note B_, 1
	note A_, 1
	note G_, 1
.loop:
	duty_cycle 2
	note_type 6, 5, 3
	sound_call .phrase1
	rest 3
	note G_, 5
	rest 3
	sound_call .phrase1
	rest 3
	note G_, 5
	rest 3
	volume_envelope 5, 4
	note C_, 14
	rest 2
	volume_envelope 5, 3
	note E_, 6
	note D_, 6
	volume_envelope 5, 2
	note C_, 4
	volume_envelope 5, 4
	note D_, 15
	rest 1
	volume_envelope 5, 3
	note F#, 6
	note G_, 6
	volume_envelope 5, 2
	note A_, 4
	volume_envelope 5, 4
	note G_, 8
	note F#, 8
	volume_envelope 5, 2
	note E_, 4
	note F#, 4
	note E_, 4
	volume_envelope 5, 4
	note D_, 8
	volume_envelope 5, 2
	note E_, 4
	note D_, 4
	note C_, 4
	volume_envelope 5, 4
	octave 3
	note B_, 8
	octave 4
	note D_, 8
	octave 3
	note_type 12, 5, 6
	note G_, 12
	note_type 6, 5, 3
	note A_, 8
	volume_envelope 5, 6
	note B_, 16
	note A_, 16
	note G_, 16
	note A_, 16
	volume_envelope 5, 3
	note B_, 8
	octave 4
	note C_, 8
	volume_envelope 5, 6
	note D_, 16
	volume_envelope 5, 3
	note E_, 4
	note C_, 2
	note E_, 4
	note D_, 4
	note C_, 2
	note E_, 4
	note C_, 2
	note E_, 4
	note D_, 2
	volume_envelope 5, 2
	note C_, 2
	volume_envelope 5, 3
	note C_, 2
	note F#, 4
	note D_, 2
	note F#, 4
	note E_, 4
	note D_, 2
	note F#, 4
	note D_, 2
	note F#, 4
	note E_, 2
	volume_envelope 5, 2
	note A_, 2
	volume_envelope 5, 3
	note D_, 2
	note E_, 7
	rest 1
	note D_, 7
	rest 1
	note C_, 4
	note D_, 4
	note C_, 4
	octave 3
	note B_, 7
	rest 1
	octave 4
	note C_, 4
	octave 3
	note B_, 4
	note A_, 4
	note G_, 7
	rest 1
	note A_, 7
	rest 1
	volume_envelope 5, 2
	note G_, 2
	note F#, 2
	note E_, 2
	note D_, 2
	volume_envelope 5, 3
	note D_, 8
	note G_, 8
	note A_, 8
	volume_envelope 5, 6
	note B_, 12
	octave 4
	note D_, 12
	volume_envelope 5, 3
	octave 3
	note G_, 8
	volume_envelope 5, 6
	note B_, 12
	octave 4
	note D_, 12
	volume_envelope 5, 3
	octave 3
	note G_, 8
	volume_envelope 5, 6
	note B_, 12
	octave 4
	note_type 12, 5, 6
	note D_, 9
	octave 3
	note_type 6, 5, 3
	note D_, 7
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 11
	sound_jump .loop

.phrase1:
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	volume_envelope 5, 4
	note D_, 12
	rest 8
	volume_envelope 5, 3
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	volume_envelope 5, 2
	note D_, 4
	volume_envelope 5, 3
	note G_, 5
	sound_ret

Music_SnapPokemonReport_Ch2:
	duty_cycle 2
	note_type 6, 4, 2
	octave 3
	note B_, 2
	note B_, 2
	note B_, 2
	octave 4
	note C_, 4
	note D_, 4
	note C_, 2
	volume_envelope 4, 3
	octave 3
	note B_, 7
	rest 9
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
	volume_envelope 4, 2
	octave 4
	note E_, 4
	note C_, 2
	note E_, 4
	note D_, 4
	note C_, 2
	note E_, 4
	note C_, 2
	note E_, 4
	note D_, 4
	note C_, 2
	note F#, 4
	note D_, 2
	note F#, 4
	note E_, 4
	note D_, 2
	note F#, 4
	note D_, 2
	note F#, 4
	note E_, 4
	note D_, 2
	volume_envelope 4, 4
	octave 3
	sound_call .phrase1
	volume_envelope 4, 4
	note D_, 8
	note F#, 8
	rest 16
	rest 4
	note G_, 8
	note G_, 8
	rest 12
	volume_envelope 4, 2
	sound_call .phrase2
	rest 16
	note G_, 8
	note G_, 8
	rest 12
	volume_envelope 4, 2
	octave 3
	sound_call .phrase2
	rest 16
	rest 16
	rest 16
	rest 12
	sound_call .phrase1
	volume_envelope 4, 4
	note D_, 8
	note F#, 8
	octave 3
	note D_, 8
	rest 16
	rest 8
	octave 2
	note D_, 8
	rest 16
	rest 8
	note D_, 8
	rest 16
	rest 8
	note D_, 8
	rest 16
	rest 16
	octave 3
	note D_, 8
	note G_, 8
	note A_, 8
	note B_, 8
	rest 4
	note G_, 8
	rest 4
	note D_, 8
	note G_, 8
	rest 16
	rest 16
	rest 16
	rest 8
	sound_jump .loop

.phrase1:
	note B_, 8
	note A_, 8
	volume_envelope 4, 2
	note G_, 4
	note A_, 4
	note G_, 4
	volume_envelope 4, 4
	note F#, 8
	volume_envelope 4, 2
	note G_, 4
	note F#, 4
	note E_, 4
	sound_ret

.phrase2:
	note G_, 4
	octave 2
	note G_, 4
	octave 3
	note G_, 4
	volume_envelope 4, 4
	octave 2
	note G_, 8
	sound_ret

Music_SnapPokemonReport_Ch3:
	note_type 6, 1, 13
	octave 2
	note G_, 2
	note G_, 2
	note G_, 2
	note G_, 4
	note G_, 4
	note G_, 2
	note G_, 6
	rest 10
.loop:
	note_type 6, 1, 13
	octave 2
	sound_call .phrase1
	sound_call .phrase2
	note D_, 7
	rest 1
	note G_, 4
	note D_, 4
	note E_, 4
	note D_, 4
	sound_call .phrase1
	sound_call .phrase2
	note D_, 7
	rest 1
	note G_, 7
	rest 1
	note D_, 7
	rest 1
.repeat1:
	note G_, 7
	rest 16
	rest 9
	note G_, 7
	rest 16
	rest 9
	note G_, 7
	rest 16
	rest 9
	note G_, 7
	rest 16
	rest 9
	sound_loop 2, .repeat1
	sound_jump .loop

.phrase1:
	note G_, 6
	note F#, 6
	note E_, 4
	note D_, 4
	note D_, 4
	note E_, 4
	note F#, 4
	note G_, 6
	note F#, 6
	note E_, 4
	note D_, 4
	note E_, 4
	octave 1
	note B_, 6
	rest 2
	octave 2
	note G_, 6
	note F#, 6
	note E_, 4
	note D_, 4
	note D_, 4
	note E_, 4
	note F#, 4
	note G_, 6
	note F#, 6
	note E_, 4
	note D_, 4
	note E_, 4
	octave 1
	note B_, 6
	rest 2
	octave 2
	note C_, 6
	note E_, 6
	note D_, 4
	note C_, 4
	note C_, 4
	note D_, 4
	note E_, 4
	note D_, 6
	sound_ret

.phrase2:
	note F#, 6
	note D_, 4
	note A_, 4
	note G_, 4
	note F#, 4
	note E_, 4
	note G_, 7
	rest 1
	note D_, 7
	rest 1
	note G_, 7
	rest 1
	note D_, 7
	rest 1
	note G_, 7
	rest 1
	sound_ret

Music_SnapPokemonReport_Ch4:
	toggle_noise 7
	drum_speed 6
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 7, 4
	drum_note 7, 2
	drum_note 7, 8
	drum_note 1, 4
	drum_note 7, 2
	drum_note 7, 2
.loop:
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase5
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase5
	sound_call .phrase3
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 4, 4
	sound_call .phrase3
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 4, 4
	sound_call .phrase4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	sound_call .phrase4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 4
	sound_jump .loop

.phrase1:
	drum_note 1, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 1, 2
	drum_note 1, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 1, 2
	drum_note 1, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 1, 2
	drum_note 1, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 7, 2
	drum_note 1, 2
	drum_note 1, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 1, 2
	drum_note 1, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	sound_ret

.phrase2:
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 1, 2
	drum_note 1, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 1, 2
	drum_note 1, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	sound_ret

.phrase3:
	drum_note 1, 2
	drum_note 7, 2
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 4, 4
	drum_note 1, 2
	drum_note 7, 2
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 4, 2
	sound_ret

.phrase4:
	drum_note 1, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 1, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	sound_ret

.phrase5:
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 4, 2
	drum_note 1, 2
	sound_ret
