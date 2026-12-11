; Pokémon Snap — Prof.Oak's Lab
; Music by Ikuko Mimori

Music_SnapOaksLab:
	channel_count 4
	channel 1, Music_SnapOaksLab_Ch1
	channel 2, Music_SnapOaksLab_Ch2
	channel 3, Music_SnapOaksLab_Ch3
	channel 4, Music_SnapOaksLab_Ch4

Music_SnapOaksLab_Ch1:
	tempo 168
	volume 7, 7
	vibrato 10, 2, 4
	duty_cycle 1
	note_type 12, 9, 2
	octave 4
.repeat1:
	note C_, 2
	note C_, 2
	note E_, 4
	note D_, 2
	note G_, 4
	octave 3
	note G_, 2
	octave 4
	note E_, 3
	note C_, 3
	note D_, 4
	rest 6
	sound_loop 2, .repeat1
.loop:
	duty_cycle 1
	note_type 12, 9, 2
	octave 4
	sound_call .phrase1
	duty_cycle 1
	volume_envelope 9, 2
	sound_call .phrase1
	volume_envelope 10, 7
	octave 3
	note A_, 12
	note F_, 4
	note B_, 8
	note G_, 4
	note B_, 4
	octave 4
	note C_, 8
	octave 3
	note A_, 4
	octave 4
	note C_, 4
	note D_, 4
	note C_, 4
	volume_envelope 10, 4
	octave 3
	note B_, 2
	note A_, 2
	note G_, 3
	rest 1
	sound_jump .loop

.phrase1:
	note C_, 2
	note C_, 2
	duty_cycle 2
	volume_envelope 10, 4
	note C_, 1
	rest 3
	duty_cycle 1
	volume_envelope 9, 2
	note D_, 2
	duty_cycle 2
	volume_envelope 10, 4
	note C_, 1
	rest 3
	duty_cycle 1
	volume_envelope 9, 2
	octave 3
	note G_, 2
	octave 4
	note E_, 3
	note C_, 1
	duty_cycle 2
	volume_envelope 10, 4
	note C_, 1
	rest 1
	duty_cycle 1
	volume_envelope 9, 2
	note D_, 4
	duty_cycle 2
	volume_envelope 10, 4
	note C_, 1
	rest 5
	duty_cycle 1
	volume_envelope 9, 2
	note C_, 2
	note C_, 2
	duty_cycle 2
	volume_envelope 10, 4
	note C_, 1
	rest 3
	duty_cycle 1
	volume_envelope 9, 2
	note D_, 2
	duty_cycle 2
	volume_envelope 10, 4
	note C_, 1
	rest 3
	duty_cycle 1
	volume_envelope 9, 2
	octave 3
	note G_, 2
	octave 4
	note E_, 3
	note C_, 1
	duty_cycle 2
	volume_envelope 10, 4
	note C_, 1
	rest 1
	duty_cycle 1
	volume_envelope 9, 2
	note D_, 4
	duty_cycle 2
	volume_envelope 10, 4
	note C_, 1
	rest 5
	sound_ret

Music_SnapOaksLab_Ch2:
	vibrato 10, 2, 4
	note_type 12, 8, 3
	rest 2
	duty_cycle 2
	volume_envelope 3, 4
	octave 4
	note C_, 2
	sound_call .phrase1
	note C_, 3
	note D_, 4
	rest 6
	note C_, 2
	sound_call .phrase1
	note C_, 3
	note D_, 2
	volume_envelope 7, 3
	octave 3
	note G_, 2
	note A_, 2
	note B_, 2
.loop:
	duty_cycle 2
	note_type 12, 7, 4
	octave 4
	note C_, 4
	octave 3
	note G_, 1
	rest 1
	octave 4
	note G_, 4
	octave 3
	note G_, 1
	rest 3
	volume_envelope 7, 3
	octave 4
	note F_, 1
	note E_, 1
	note D_, 3
	note E_, 1
	volume_envelope 7, 4
	octave 3
	note G_, 1
	rest 1
	volume_envelope 7, 3
	octave 4
	note C_, 2
	note D_, 2
	volume_envelope 7, 4
	octave 3
	note G_, 1
	rest 7
	volume_envelope 7, 3
	octave 4
	note G_, 2
	sound_call .phrase2
	rest 1
	volume_envelope 7, 3
	octave 4
	note E_, 2
	note D_, 2
	volume_envelope 7, 4
	note E_, 4
	octave 3
	note G_, 1
	rest 1
	octave 4
	note C_, 4
	octave 3
	note G_, 1
	rest 5
	octave 4
	note G_, 4
	octave 3
	note G_, 1
	rest 3
	volume_envelope 7, 3
	octave 4
	note F_, 2
	volume_envelope 7, 4
	octave 3
	note G_, 1
	rest 1
	octave 4
	note D_, 4
	note E_, 4
	octave 3
	note G_, 1
	rest 3
	volume_envelope 7, 3
	octave 4
	note D_, 2
	volume_envelope 7, 4
	octave 3
	note G_, 1
	rest 1
	note B_, 4
	octave 4
	note C_, 4
	octave 3
	note G_, 1
	rest 1
	note G_, 4
	note G_, 1
	rest 1
	octave 4
	note E_, 4
	volume_envelope 7, 3
	note D_, 2
	note E_, 2
	sound_call .phrase2
	rest 7
	volume_envelope 7, 3
	note A_, 2
	note B_, 2
	octave 4
	note C_, 2
	volume_envelope 7, 4
	note D_, 4
	volume_envelope 7, 3
	note C_, 2
	octave 3
	note B_, 2
	volume_envelope 7, 4
	note A_, 4
	volume_envelope 7, 3
	note B_, 2
	volume_envelope 7, 4
	note G_, 4
	rest 6
	octave 4
	note E_, 4
	note E_, 4
	volume_envelope 7, 3
	note D_, 2
	volume_envelope 7, 4
	note E_, 4
	volume_envelope 7, 3
	note C_, 2
	volume_envelope 7, 4
	note D_, 4
	rest 2
	note G_, 4
	rest 6
	sound_jump .loop

.phrase1:
	note C_, 2
	note E_, 4
	note D_, 2
	note G_, 4
	octave 3
	note G_, 2
	octave 4
	note E_, 3
	sound_ret

.phrase2:
	volume_envelope 7, 4
	octave 3
	note G_, 1
	rest 1
	octave 4
	note G_, 4
	octave 3
	note G_, 1
	sound_ret

Music_SnapOaksLab_Ch3:
	note_type 12, 1, 0
	rest 16
	rest 16
	rest 16
	rest 12
	octave 1
	note G_, 3
	rest 1
.loop:
	note_type 12, 1, 0
	octave 2
	sound_call .phrase1
	octave 2
	note C_, 2
	note D_, 1
	rest 1
	sound_call .phrase1
	octave 2
	note C_, 2
	note D_, 1
	rest 1
	note C_, 2
	rest 1
	note F_, 2
	rest 1
	note D_, 4
	octave 1
	note B_, 2
	octave 2
	note C_, 2
	note D_, 1
	rest 1
	note E_, 2
	rest 1
	note G_, 2
	rest 1
	note E_, 4
	note E_, 2
	note F_, 2
	note G_, 1
	rest 1
	note F_, 3
	rest 1
	note C_, 2
	note F_, 4
	note D_, 2
	note E_, 2
	note F_, 1
	rest 1
	note G_, 2
	rest 4
	octave 1
	note G_, 3
	rest 7
	sound_jump .loop

.phrase1:
	note C_, 2
	rest 1
	octave 1
	note G_, 2
	rest 1
	note A_, 4
	note B_, 2
	octave 2
	note C_, 2
	note D_, 1
	rest 1
	note C_, 2
	rest 1
	octave 1
	note G_, 2
	rest 1
	note A_, 4
	note B_, 2
	octave 2
	note C_, 2
	note D_, 1
	rest 1
	note C_, 2
	rest 1
	octave 1
	note G_, 2
	rest 1
	note A_, 4
	note B_, 2
	octave 2
	note C_, 2
	note D_, 1
	rest 1
	note C_, 2
	rest 1
	octave 1
	note G_, 2
	rest 1
	note A_, 4
	note B_, 2
	sound_ret

Music_SnapOaksLab_Ch4:
	toggle_noise 7
	drum_speed 12
	rest 16
	rest 16
	rest 16
	rest 12
	drum_note 4, 2
	drum_note 4, 2
.loop:
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase1
	drum_note 7, 6
	drum_note 7, 4
	drum_note 7, 1
	drum_note 6, 1
	drum_note 4, 1
	drum_note 6, 1
	drum_note 7, 2
	sound_jump .loop

.phrase1:
	drum_note 7, 3
	drum_note 7, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 7, 2
	drum_note 7, 3
	drum_note 7, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 3
	drum_note 7, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 7, 2
	drum_note 6, 2
	drum_note 4, 2
	drum_note 7, 2
	sound_ret

.phrase2:
	drum_note 7, 3
	drum_note 7, 1
	drum_note 6, 2
	drum_note 7, 2
	drum_note 3, 2
	drum_note 6, 2
	drum_note 6, 2
	drum_note 7, 2
	sound_ret
