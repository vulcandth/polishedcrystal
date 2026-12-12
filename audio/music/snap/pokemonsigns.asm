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
	duty_cycle 2
	note_type 12, 6, 2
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
	sound_call .phrase3
.loop:
	duty_cycle 2
	note_type 12, 6, 2
	octave 3
	sound_call .phrase1
	sound_call .phrase3
	volume_envelope 6, 2
	octave 3
	sound_call .phrase1
	note G_, 2
	sound_call .phrase2
	note E_, 8
	note G_, 8
	octave 4
	note C_, 16
	octave 3
	note B_, 8
	octave 4
	note D_, 8
	note C_, 16
	octave 3
	note G_, 10
	sound_call .phrase2
	note E_, 8
	note C_, 8
	volume_envelope 6, 2
	sound_call .phrase1
	sound_call .phrase3
	sound_jump .loop

.phrase1:
	note G_, 2
	note C_, 2
	volume_envelope 7, 4
	octave 4
	note C_, 2
	volume_envelope 6, 2
	octave 3
	note C_, 2
	note G_, 2
	note C_, 2
	volume_envelope 7, 4
	octave 4
	note C_, 2
	note C_, 2
	volume_envelope 6, 2
	octave 3
	note G_, 2
	note C_, 2
	volume_envelope 7, 4
	octave 4
	note C_, 2
	volume_envelope 6, 2
	octave 3
	note C_, 2
	sound_ret

.phrase2:
	volume_envelope 7, 4
	note E_, 2
	note F_, 2
	note G_, 2
	volume_envelope 7, 7
	octave 4
	note C_, 16
	octave 3
	note B_, 8
	note G_, 8
	note F_, 8
	note G_, 8
	sound_ret

.phrase3:
	note G_, 2
	note C_, 2
	volume_envelope 7, 4
	octave 4
	note C_, 2
	note C_, 2
	sound_ret

Music_SnapPokemonSigns_Ch2:
	note_type 12, 8, 3
	rest 16
	rest 16
	rest 4
	duty_cycle 2
	volume_envelope 5, 4
	octave 3
	sound_call .phrase3
	note G_, 2
.loop:
	duty_cycle 2
	note_type 12, 4, 4
	octave 4
	sound_call .phrase1
	sound_call .phrase2
	note G_, 2
	volume_envelope 4, 4
	octave 4
	sound_call .phrase1
	sound_call .phrase2
	note G_, 2
	rest 4
	sound_call .phrase3
	note G_, 2
	sound_jump .loop

.phrase1:
	note C_, 4
	volume_envelope 5, 4
	octave 3
	note G_, 2
	rest 2
	volume_envelope 4, 2
	note F_, 2
	note G_, 2
	volume_envelope 5, 4
	note G_, 2
	note G_, 2
	volume_envelope 4, 4
	note B_, 4
	volume_envelope 5, 4
	note G_, 2
	rest 2
	volume_envelope 4, 4
	note F_, 4
	volume_envelope 5, 4
	note G_, 2
	note G_, 2
	volume_envelope 4, 4
	note E_, 4
	volume_envelope 5, 4
	note G_, 2
	rest 2
	volume_envelope 4, 2
	note F_, 2
	note E_, 2
	volume_envelope 5, 4
	note G_, 2
	note G_, 2
	volume_envelope 4, 4
	note C_, 4
	volume_envelope 5, 4
	note G_, 2
	rest 2
	volume_envelope 4, 4
	note C_, 4
	volume_envelope 5, 4
	note G_, 2
	note G_, 2
	volume_envelope 4, 4
	octave 4
	note C_, 4
	volume_envelope 5, 4
	octave 3
	note G_, 2
	rest 2
	volume_envelope 4, 2
	note F_, 2
	note G_, 2
	volume_envelope 5, 4
	note G_, 2
	note G_, 2
	volume_envelope 4, 4
	note B_, 4
	volume_envelope 5, 4
	note G_, 2
	rest 2
	volume_envelope 4, 4
	note F_, 4
	volume_envelope 5, 4
	note G_, 2
	sound_ret

.phrase2:
	note G_, 2
	volume_envelope 4, 4
	note E_, 4
	volume_envelope 5, 4
	note G_, 2
	volume_envelope 4, 2
	note G_, 2
	volume_envelope 4, 4
	note B_, 4
	volume_envelope 5, 4
	note G_, 2
	note G_, 2
	volume_envelope 4, 2
	note F_, 2
	note G_, 2
	volume_envelope 5, 4
	note G_, 2
	rest 2
	volume_envelope 4, 4
	octave 4
	note C_, 4
	volume_envelope 5, 4
	octave 3
	note G_, 2
	sound_ret

.phrase3:
	note G_, 2
	rest 6
	note G_, 2
	note G_, 2
	rest 4
	note G_, 2
	rest 6
	note G_, 2
	sound_ret

Music_SnapPokemonSigns_Ch3:
	note_type 12, 1, 13
	octave 2
	sound_call .phrase2
	note C_, 3
	rest 3
	note D_, 3
	rest 1
	sound_call .phrase2
	note C_, 3
	rest 3
	note D_, 2
	octave 1
	note B_, 2
.loop:
	note_type 12, 1, 13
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
	note C_, 3
	rest 3
	note D_, 3
	rest 1
	note C_, 4
	rest 2
	note C_, 3
	rest 1
	note C_, 2
	octave 1
	note B_, 2
	octave 2
	note D_, 2
	note C_, 4
	rest 2
	note C_, 3
	rest 3
	note D_, 3
	rest 1
	note C_, 4
	rest 2
	note C_, 3
	rest 1
	note C_, 2
	octave 1
	note B_, 2
	octave 2
	note D_, 2
	note C_, 4
	rest 2
	note C_, 3
	rest 3
	note D_, 3
	rest 1
	note C_, 4
	rest 2
	note C_, 3
	rest 1
	sound_ret

.phrase2:
	note C_, 4
	rest 2
	note C_, 3
	rest 3
	note D_, 3
	rest 1
	note C_, 4
	rest 2
	sound_ret

Music_SnapPokemonSigns_Ch4:
	toggle_noise 7
	drum_speed 12
	sound_call .phrase1
	drum_note 7, 6
	drum_note 7, 2
	sound_call .phrase1
	drum_note 7, 6
	drum_note 7, 2
.loop:
.repeat1:
	drum_note 9, 2
	drum_note 4, 4
	drum_note 7, 2
	drum_note 7, 6
	drum_note 7, 2
	drum_note 9, 2
	drum_note 4, 4
	drum_note 7, 2
	drum_note 7, 6
	drum_note 7, 2
	drum_note 9, 2
	drum_note 4, 4
	drum_note 7, 2
	drum_note 7, 6
	drum_note 7, 2
	drum_note 9, 2
	drum_note 4, 4
	drum_note 7, 2
	drum_note 7, 6
	drum_note 7, 2
	drum_note 9, 2
	drum_note 4, 4
	drum_note 7, 2
	drum_note 7, 6
	drum_note 7, 2
	drum_note 9, 2
	drum_note 4, 4
	drum_note 7, 2
	drum_note 7, 6
	drum_note 7, 2
	drum_note 9, 2
	drum_note 4, 4
	drum_note 7, 2
	drum_note 7, 6
	drum_note 7, 2
	drum_note 9, 2
	drum_note 4, 4
	drum_note 7, 2
	drum_note 7, 6
	drum_note 7, 2
	sound_loop 2, .repeat1
	sound_call .phrase1
	drum_note 7, 6
	drum_note 7, 2
	sound_jump .loop

.phrase1:
	drum_note 9, 2
	drum_note 4, 4
	drum_note 7, 2
	drum_note 7, 6
	drum_note 7, 2
	drum_note 9, 2
	drum_note 4, 4
	drum_note 7, 2
	sound_ret
