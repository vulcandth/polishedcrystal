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
	vibrato 10, 2, 4
	duty_cycle 1
	note_type 6, 9, 2
	octave 4
	note D_, 2
	note D_, 2
	note D_, 2
	note E_, 3
	rest 1
	note F#, 3
	rest 1
	note E_, 2
	note D_, 3
	rest 5
	duty_cycle 2
	volume_envelope 8, 3
	note G_, 1
	note F#, 1
	note E_, 1
	note D_, 1
	note C_, 1
	octave 3
	note B_, 1
	note A_, 1
	note G_, 1
.loop:
	duty_cycle 1
	note_type 6, 9, 2
	sound_call .phrase1
	rest 6
	duty_cycle 1
	volume_envelope 9, 2
	sound_call .phrase1
	rest 6
	duty_cycle 1
	volume_envelope 9, 2
	note C_, 14
	rest 2
	note E_, 6
	note D_, 6
	note C_, 4
	note D_, 15
	rest 1
	note F#, 6
	note G_, 6
	note A_, 4
	note G_, 8
	note F#, 8
	note E_, 4
	note F#, 4
	note E_, 4
	note D_, 8
	note E_, 4
	note D_, 4
	note C_, 4
	octave 3
	note B_, 8
	octave 4
	note D_, 8
	duty_cycle 2
	octave 3
	note_type 12, 8, 3
	note G_, 12
	note_type 6, 8, 3
	note A_, 8
	note B_, 16
	note A_, 16
	note G_, 16
	note A_, 16
	note B_, 8
	octave 4
	note C_, 8
	note D_, 16
	note E_, 2
	rest 2
	note C_, 2
	note E_, 2
	rest 2
	note D_, 2
	rest 2
	note C_, 2
	note E_, 2
	rest 2
	note C_, 2
	note E_, 2
	rest 2
	note D_, 2
	duty_cycle 1
	volume_envelope 9, 2
	note C_, 2
	duty_cycle 2
	volume_envelope 8, 3
	note C_, 2
	note F#, 2
	rest 2
	note D_, 2
	note F#, 2
	rest 2
	note E_, 2
	rest 2
	note D_, 2
	note F#, 2
	rest 2
	note D_, 2
	note F#, 2
	rest 2
	note E_, 2
	duty_cycle 1
	volume_envelope 9, 2
	note A_, 2
	duty_cycle 2
	volume_envelope 8, 3
	note D_, 2
	note E_, 7
	rest 1
	note D_, 7
	rest 1
	note C_, 3
	rest 1
	note D_, 3
	rest 1
	note C_, 3
	rest 1
	octave 3
	note B_, 7
	rest 1
	octave 4
	note C_, 3
	rest 1
	octave 3
	note B_, 3
	rest 1
	note A_, 3
	rest 1
	note G_, 7
	rest 1
	note A_, 7
	rest 1
	duty_cycle 1
	volume_envelope 9, 2
	note G_, 2
	note F#, 2
	note E_, 2
	note D_, 2
	duty_cycle 2
	volume_envelope 8, 3
	note D_, 8
	note G_, 8
	note A_, 8
	note B_, 12
	octave 4
	note D_, 12
	octave 3
	note G_, 8
	note B_, 12
	octave 4
	note D_, 12
	octave 3
	note G_, 8
	note B_, 12
	octave 4
	note_type 12, 8, 3
	note D_, 9
	duty_cycle 1
	octave 3
	note_type 6, 9, 2
	note D_, 3
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 15
	sound_jump .loop

.phrase1:
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	note D_, 12
	rest 8
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	note D_, 4
	duty_cycle 2
	volume_envelope 8, 3
	note G_, 2
	rest 6
	note G_, 2
	sound_ret

Music_SnapPokemonReport_Ch2:
	vibrato 10, 2, 4
	duty_cycle 2
	note_type 6, 6, 2
	octave 3
	note B_, 2
	note B_, 2
	note B_, 2
	octave 4
	note C_, 3
	rest 1
	note D_, 3
	rest 1
	note C_, 2
	octave 3
	note B_, 3
	rest 13
.loop:
	note_type 6, 8, 3
	rest 16
	rest 16
	rest 16
	duty_cycle 2
	volume_envelope 6, 2
	octave 4
	note G_, 8
	note G_, 8
	rest 16
	rest 16
	rest 16
	note G_, 8
	note G_, 8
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
	octave 3
	sound_call .phrase1
	note E_, 4
	note D_, 8
	note F#, 8
	rest 16
	rest 4
.repeat1:
	note G_, 8
	note G_, 8
	rest 12
	octave 4
	note G_, 4
	octave 3
	note G_, 4
	octave 4
	note G_, 4
	octave 3
	note G_, 8
	rest 16
	sound_loop 2, .repeat1
	rest 16
	rest 16
	rest 12
	sound_call .phrase1
	note E_, 4
	note D_, 8
	note F#, 8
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
	octave 4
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
	note G_, 4
	note A_, 4
	note G_, 4
	note F#, 8
	note G_, 4
	note F#, 4
	sound_ret

Music_SnapPokemonReport_Ch3:
	note_type 6, 1, 0
	octave 2
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	note G_, 1
	rest 3
	note G_, 2
	rest 2
	note G_, 2
	note G_, 2
	rest 14
.loop:
	note_type 6, 1, 0
	octave 2
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
	note G_, 3
	rest 1
	note D_, 3
	rest 1
	note E_, 3
	rest 1
	note D_, 3
	rest 1
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase3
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
	note G_, 5
	rest 1
	note F#, 5
	rest 1
	note E_, 3
	rest 1
	note D_, 3
	rest 1
	note D_, 3
	rest 1
	note E_, 3
	rest 1
	note F#, 3
	rest 1
	note G_, 5
	rest 1
	note F#, 5
	rest 1
	note E_, 3
	rest 1
	note D_, 3
	rest 1
	note E_, 3
	rest 1
	octave 1
	note B_, 5
	rest 3
	octave 2
	note G_, 5
	rest 1
	note F#, 5
	rest 1
	note E_, 3
	rest 1
	note D_, 3
	rest 1
	note D_, 3
	rest 1
	note E_, 3
	rest 1
	note F#, 3
	rest 1
	note G_, 5
	rest 1
	note F#, 5
	rest 1
	note E_, 3
	rest 1
	note D_, 3
	rest 1
	note E_, 3
	rest 1
	octave 1
	note B_, 5
	rest 3
	octave 2
	note C_, 5
	rest 1
	note E_, 5
	rest 1
	note D_, 3
	rest 1
	note C_, 3
	rest 1
	sound_ret

.phrase2:
	note C_, 3
	rest 1
	note D_, 3
	rest 1
	note E_, 3
	rest 1
	note D_, 5
	rest 1
	note F#, 5
	rest 1
	note D_, 3
	rest 1
	note A_, 3
	rest 1
	note G_, 3
	rest 1
	note F#, 3
	rest 1
	note E_, 3
	rest 1
	note G_, 7
	rest 1
	note D_, 7
	rest 1
	sound_ret

.phrase3:
	note G_, 7
	rest 1
	note D_, 7
	rest 1
	note G_, 7
	rest 1
	note D_, 7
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
	drum_note 1, 1
	drum_note 6, 2
	drum_note 6, 1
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
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 6, 2
	sound_call .phrase3
	drum_note 7, 2
	drum_note 3, 2
	drum_note 6, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	sound_call .phrase4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 7, 4
	drum_note 6, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 3, 2
	sound_call .phrase4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 7, 4
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 1
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 2
	drum_note 6, 2
	sound_jump .loop

.phrase1:
	drum_note 1, 4
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 1, 2
	drum_note 1, 4
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 1, 2
	drum_note 1, 4
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 1, 2
	drum_note 1, 4
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 7, 2
	drum_note 1, 2
	drum_note 1, 4
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	sound_ret

.phrase2:
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 1, 2
	drum_note 1, 4
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 1, 2
	drum_note 1, 4
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 4
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 1, 2
	drum_note 1, 4
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	sound_ret

.phrase3:
	drum_note 1, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 6, 2
	drum_note 1, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 6, 2
	drum_note 7, 2
	sound_ret

.phrase4:
	drum_note 1, 4
	drum_note 6, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 7, 4
	drum_note 6, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 1, 4
	drum_note 6, 2
	sound_ret

.phrase5:
	drum_note 7, 2
	drum_note 7, 4
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 6, 2
	drum_note 1, 2
	sound_ret
