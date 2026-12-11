; Pokémon Snap — Pokémon Signs
; Music by Ikuko Mimori

Music_SnapPokemonSigns:
	channel_count 4
	channel 1, Music_SnapPokemonSigns_Ch1
	channel 2, Music_SnapPokemonSigns_Ch2
	channel 3, Music_SnapPokemonSigns_Ch3
	channel 4, Music_SnapPokemonSigns_Ch4

Music_SnapPokemonSigns_Ch1:
	tempo 159
	volume 7, 7
	vibrato 10, 2, 4
	duty_cycle 2
	note_type 12, 8, 2
	octave 3
.repeat1:
	note G_, 2
	note C_, 2
	octave 4
	note C_, 2
	octave 3
	note C_, 2
	note G_, 2
	note C_, 2
	octave 4
	note C_, 2
	octave 3
	note C_, 2
	sound_loop 2, .repeat1
	sound_call .phrase1
	sound_call .phrase2
.loop:
	duty_cycle 2
	note_type 12, 8, 2
	octave 3
	sound_call .phrase1
	sound_call .phrase2
	volume_envelope 8, 2
	octave 3
	sound_call .phrase1
	rest 1
	volume_envelope 8, 2
	octave 3
	note C_, 2
	note G_, 2
	volume_envelope 10, 4
	octave 4
	sound_call .phrase3
	note E_, 8
	note G_, 8
	volume_envelope 9, 7
	octave 5
	note C_, 16
	volume_envelope 10, 7
	octave 4
	note B_, 8
	volume_envelope 9, 7
	octave 5
	note D_, 8
	note C_, 16
	volume_envelope 10, 7
	octave 4
	note G_, 10
	volume_envelope 10, 4
	sound_call .phrase3
	note E_, 8
	note C_, 8
	volume_envelope 8, 2
	octave 3
	sound_call .phrase1
	sound_call .phrase2
	sound_jump .loop

.phrase1:
	note G_, 2
	note C_, 2
	volume_envelope 10, 4
	octave 4
	note C_, 1
	rest 1
	volume_envelope 8, 2
	octave 3
	note C_, 2
	note G_, 2
	note C_, 2
	volume_envelope 10, 4
	octave 4
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	volume_envelope 8, 2
	octave 3
	note G_, 2
	note C_, 2
	volume_envelope 10, 4
	octave 4
	note C_, 1
	sound_ret

.phrase2:
	rest 1
	volume_envelope 8, 2
	octave 3
	note C_, 2
	note G_, 2
	note C_, 2
	volume_envelope 10, 4
	octave 4
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	sound_ret

.phrase3:
	note E_, 2
	note F_, 2
	note G_, 2
	volume_envelope 9, 7
	octave 5
	note C_, 16
	volume_envelope 10, 7
	octave 4
	note B_, 8
	note G_, 8
	note F_, 8
	note G_, 8
	sound_ret

Music_SnapPokemonSigns_Ch2:
	vibrato 10, 2, 4
	note_type 12, 8, 3
	rest 16
	rest 16
	rest 4
	duty_cycle 2
	volume_envelope 7, 4
	octave 3
	sound_call .phrase3
.loop:
	duty_cycle 1
	note_type 12, 7, 2
	sound_call .phrase1
	note G_, 1
	rest 1
	duty_cycle 1
	volume_envelope 7, 2
	octave 4
	note C_, 4
	duty_cycle 2
	sound_call .phrase2
	note G_, 1
	rest 1
	duty_cycle 1
	volume_envelope 7, 2
	sound_call .phrase1
	note G_, 1
	rest 1
	duty_cycle 1
	volume_envelope 7, 2
	octave 4
	note C_, 4
	duty_cycle 2
	sound_call .phrase2
	note G_, 1
	rest 5
	sound_call .phrase3
	sound_jump .loop

.phrase1:
	octave 4
	note C_, 4
	duty_cycle 2
	volume_envelope 7, 4
	octave 3
	note G_, 1
	rest 3
	duty_cycle 1
	volume_envelope 7, 2
	note F_, 2
	note G_, 2
	duty_cycle 2
	volume_envelope 7, 4
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	duty_cycle 1
	volume_envelope 7, 2
	note B_, 4
	duty_cycle 2
	volume_envelope 7, 4
	note G_, 1
	rest 3
	duty_cycle 1
	volume_envelope 7, 2
	note F_, 4
	duty_cycle 2
	volume_envelope 7, 4
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	duty_cycle 1
	volume_envelope 7, 2
	note E_, 4
	duty_cycle 2
	volume_envelope 7, 4
	note G_, 1
	rest 3
	duty_cycle 1
	volume_envelope 7, 2
	note F_, 2
	note E_, 2
	duty_cycle 2
	volume_envelope 7, 4
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	duty_cycle 1
	volume_envelope 7, 2
	note C_, 4
	duty_cycle 2
	volume_envelope 7, 4
	note G_, 1
	rest 3
	duty_cycle 1
	volume_envelope 7, 2
	note C_, 4
	duty_cycle 2
	volume_envelope 7, 4
	note G_, 1
	rest 1
	sound_ret

.phrase2:
	volume_envelope 7, 4
	octave 3
	note G_, 1
	rest 3
	duty_cycle 1
	volume_envelope 7, 2
	note F_, 2
	note G_, 2
	duty_cycle 2
	volume_envelope 7, 4
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	duty_cycle 1
	volume_envelope 7, 2
	note B_, 4
	duty_cycle 2
	volume_envelope 7, 4
	note G_, 1
	rest 3
	duty_cycle 1
	volume_envelope 7, 2
	note F_, 4
	duty_cycle 2
	volume_envelope 7, 4
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	duty_cycle 1
	volume_envelope 7, 2
	note E_, 4
	duty_cycle 2
	volume_envelope 7, 4
	note G_, 1
	rest 1
	duty_cycle 1
	volume_envelope 7, 2
	note G_, 2
	note B_, 4
	duty_cycle 2
	volume_envelope 7, 4
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	duty_cycle 1
	volume_envelope 7, 2
	note F_, 2
	note G_, 2
	duty_cycle 2
	volume_envelope 7, 4
	note G_, 1
	rest 3
	duty_cycle 1
	volume_envelope 7, 2
	octave 4
	note C_, 4
	duty_cycle 2
	volume_envelope 7, 4
	octave 3
	note G_, 1
	rest 1
	sound_ret

.phrase3:
	note G_, 1
	rest 7
	note G_, 1
	rest 1
	note G_, 1
	rest 5
	note G_, 1
	rest 7
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	sound_ret

Music_SnapPokemonSigns_Ch3:
	note_type 12, 1, 0
	octave 2
	sound_call .phrase2
	note C_, 1
	rest 5
	note D_, 3
	rest 1
	sound_call .phrase2
	note C_, 1
	rest 5
	note D_, 2
	octave 1
	note B_, 2
.loop:
	note_type 12, 1, 0
	octave 2
	sound_call .phrase1
	note C_, 2
	octave 1
	note B_, 2
	octave 2
	note D_, 2
	sound_call .phrase1
	note C_, 2
	octave 1
	note B_, 2
	octave 2
	note D_, 2
	sound_call .phrase1
	note C_, 2
	octave 1
	note B_, 2
	octave 2
	note D_, 2
	sound_jump .loop

.phrase1:
	note C_, 4
	rest 2
	note C_, 1
	rest 5
	note D_, 3
	rest 1
	note C_, 4
	rest 2
	note C_, 1
	rest 3
	note C_, 2
	octave 1
	note B_, 2
	octave 2
	note D_, 2
	note C_, 4
	rest 2
	note C_, 1
	rest 5
	note D_, 3
	rest 1
	note C_, 4
	rest 2
	note C_, 1
	rest 3
	note C_, 2
	octave 1
	note B_, 2
	octave 2
	note D_, 2
	note C_, 4
	rest 2
	note C_, 1
	rest 5
	note D_, 3
	rest 1
	note C_, 4
	rest 2
	note C_, 1
	rest 3
	sound_ret

.phrase2:
	note C_, 4
	rest 2
	note C_, 1
	rest 5
	note D_, 3
	rest 1
	note C_, 4
	rest 2
	sound_ret

Music_SnapPokemonSigns_Ch4:
	toggle_noise 7
	drum_speed 12
	sound_call .phrase2
.loop:
	sound_call .phrase1
	drum_note 7, 2
	drum_note 7, 1
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	sound_call .phrase1
	drum_note 7, 2
	drum_note 7, 1
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	sound_call .phrase2
	sound_jump .loop

.phrase1:
	drum_note 9, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 1
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 1
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 1
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 1
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 1
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 1
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 6, 2
	sound_ret

.phrase2:
	drum_note 9, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 1
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 1
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 1
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 1
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 2
	drum_note 7, 2
	sound_ret
