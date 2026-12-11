; Pokémon Snap — Camera Check
; Music by Ikuko Mimori

Music_SnapCameraCheck:
	channel_count 4
	channel 1, Music_SnapCameraCheck_Ch1
	channel 2, Music_SnapCameraCheck_Ch2
	channel 3, Music_SnapCameraCheck_Ch3
	channel 4, Music_SnapCameraCheck_Ch4

Music_SnapCameraCheck_Ch1:
	tempo 159
	volume 7, 7
	vibrato 10, 2, 4
.loop:
	duty_cycle 1
	note_type 4, 9, 2
	octave 4
	sound_call .phrase1
	note G_, 12
	note F_, 12
	sound_call .phrase1
	note G_, 12
	note F_, 12
	note_type 8, 9, 2
	note E_, 9
	note_type 4, 9, 2
	rest 6
	note_type 8, 9, 2
	note G_, 9
	note_type 4, 9, 2
	rest 6
	note_type 8, 9, 2
	note A_, 9
	note_type 4, 9, 2
	rest 6
	note_type 8, 9, 2
	note B_, 9
	note_type 4, 9, 2
	rest 6
	note_type 8, 9, 2
	note E_, 9
	note_type 4, 9, 2
	rest 6
	note_type 8, 9, 2
	note G_, 9
	note_type 4, 9, 2
	rest 6
	note_type 8, 9, 2
	note A_, 9
	note_type 4, 9, 2
	rest 6
	note_type 8, 9, 2
	note B_, 9
	note_type 4, 9, 2
	rest 6
	note E_, 3
	duty_cycle 2
	volume_envelope 10, 4
	octave 3
	note G_, 3
	note A_, 3
	note B_, 3
	octave 4
	note C_, 3
	note D_, 3
	note C_, 3
	octave 3
	note B_, 3
	note A_, 4
	rest 2
	note G_, 3
	note A_, 4
	rest 2
	note E_, 4
	rest 2
	note G_, 4
	rest 11
	octave 4
	note C_, 3
	rest 9
	duty_cycle 1
	note_type 8, 9, 2
	note B_, 9
	duty_cycle 2
	note_type 4, 10, 4
	note F_, 4
	rest 2
	note E_, 3
	rest 3
	note D_, 3
	note E_, 3
	rest 3
	note C_, 3
	rest 3
	octave 3
	note G_, 3
	duty_cycle 1
	octave 4
	note_type 8, 9, 2
	sound_call .phrase2
	duty_cycle 2
	volume_envelope 10, 4
	note G_, 1
	note F_, 1
	note E_, 1
	note D_, 1
	note C_, 1
	volume_envelope 8, 4
	octave 3
	note B_, 1
	note A_, 1
	note G_, 2
	rest 3
	duty_cycle 1
	octave 4
	note_type 8, 9, 2
	note E_, 9
	note_type 4, 9, 2
	rest 6
	note_type 8, 9, 2
	sound_call .phrase2
	duty_cycle 2
	volume_envelope 10, 4
	note G_, 2
	rest 1
	note A_, 2
	rest 4
	note G_, 2
	rest 1
	duty_cycle 1
	note_type 8, 9, 2
	note E_, 9
	note_type 4, 9, 2
	rest 6
	note_type 8, 9, 2
	note G_, 9
	note_type 4, 9, 2
	rest 6
	note_type 8, 9, 2
	note A_, 9
	note_type 4, 9, 2
	rest 6
	note_type 8, 9, 2
	note B_, 9
	note_type 4, 9, 2
	rest 6
	sound_jump .loop

.phrase1:
	note E_, 12
	note F_, 12
	note G_, 12
	octave 5
	note C_, 12
	octave 4
	note B_, 12
	note A_, 12
	sound_ret

.phrase2:
	note G_, 9
	note_type 4, 9, 2
	rest 6
	note_type 8, 9, 2
	note A_, 9
	note_type 4, 9, 2
	rest 6
	note B_, 12
	sound_ret

Music_SnapCameraCheck_Ch2:
	vibrato 10, 2, 4
.loop:
	duty_cycle 1
	octave 3
	note_type 12, 4, 7
	note E_, 16
	note F_, 16
	note G_, 16
	note_type 8, 4, 7
	note A_, 12
	duty_cycle 2
	octave 4
	note_type 4, 6, 2
	note B_, 12
	octave 5
	note C_, 12
	octave 4
	note G_, 12
	rest 16
	rest 16
	rest 16
	sound_call .phrase2
	rest 9
	volume_envelope 6, 2
	octave 4
	note E_, 9
	note C_, 9
	octave 3
	note G_, 6
	octave 4
	note C_, 12
	rest 12
	note E_, 9
	note C_, 3
	volume_envelope 7, 4
	octave 3
	note G_, 3
	rest 3
	volume_envelope 6, 2
	note G_, 6
	octave 4
	note E_, 12
	volume_envelope 7, 4
	octave 3
	note G_, 3
	rest 9
	volume_envelope 6, 2
	octave 4
	note C_, 12
	duty_cycle 1
	octave 3
	note_type 8, 4, 7
	note G_, 12
	duty_cycle 2
	octave 4
	note_type 4, 6, 2
	note E_, 12
	note D_, 12
	volume_envelope 7, 4
	octave 3
	note G_, 3
	rest 9
	volume_envelope 6, 2
	octave 4
	note F_, 12
	volume_envelope 7, 4
	octave 3
	note G_, 3
	rest 9
	volume_envelope 6, 2
	octave 4
	note E_, 9
	note G_, 9
	note F_, 6
	note E_, 12
	note C_, 12
	note E_, 9
	note G_, 3
	volume_envelope 7, 4
	octave 3
	note G_, 3
	rest 3
	volume_envelope 6, 2
	octave 4
	note F_, 6
	note E_, 12
	volume_envelope 7, 4
	octave 3
	note G_, 3
	sound_call .phrase1
	note C_, 12
	note C_, 12
	rest 12
	sound_call .phrase2
	sound_call .phrase1
	note C_, 12
	rest 16
	rest 8
	sound_call .phrase2
	rest 9
	sound_jump .loop

.phrase1:
	rest 9
	volume_envelope 6, 2
	octave 4
	note C_, 9
	octave 3
	note G_, 9
	octave 4
	note E_, 6
	sound_ret

.phrase2:
	volume_envelope 7, 4
	octave 3
	note G_, 3
	rest 16
	rest 5
	note G_, 3
	sound_ret

Music_SnapCameraCheck_Ch3:
.loop:
	note_type 4, 1, 0
	octave 2
	note C_, 14
	rest 16
	rest 16
	rest 2
	note D_, 14
	rest 16
	rest 16
	rest 2
	note E_, 14
	rest 16
	rest 16
	rest 2
	note D_, 14
	rest 16
	rest 16
	rest 2
	note C_, 8
.repeat1:
	rest 1
	note C_, 5
	rest 4
	note E_, 6
	note D_, 8
	rest 4
	note G_, 8
	rest 4
	note C_, 8
	rest 1
	note C_, 5
	rest 4
	note E_, 6
	note D_, 8
	rest 4
	octave 1
	note B_, 8
	rest 4
	octave 2
	note C_, 8
	rest 1
	note C_, 5
	rest 4
	note E_, 6
	note D_, 8
	rest 4
	note G_, 8
	rest 4
	note C_, 8
	rest 1
	note C_, 5
	rest 4
	note E_, 6
	note D_, 8
	rest 4
	octave 1
	note G_, 8
	rest 4
	octave 2
	note C_, 8
	sound_loop 2, .repeat1
	sound_call .phrase1
	note E_, 6
	note D_, 8
	rest 4
	octave 1
	note B_, 8
	rest 4
	octave 2
	note C_, 8
	sound_call .phrase1
	note E_, 6
	note D_, 8
	rest 4
	octave 1
	note G_, 8
	rest 4
	sound_jump .loop

.phrase1:
	rest 1
	note C_, 5
	rest 4
	note E_, 6
	note D_, 8
	rest 4
	note G_, 8
	rest 4
	note C_, 8
	rest 1
	note C_, 5
	rest 4
	sound_ret

Music_SnapCameraCheck_Ch4:
	toggle_noise 7
	drum_speed 4
.loop:
	drum_note 7, 12
	drum_note 6, 6
	drum_note 7, 6
	drum_note 7, 16
	rest 2
	drum_note 6, 6
	drum_note 7, 9
	drum_note 7, 3
	drum_note 6, 6
	drum_note 7, 6
	drum_note 7, 12
	drum_note 6, 6
	drum_note 6, 6
	drum_note 6, 9
	drum_note 7, 3
	drum_note 7, 3
	drum_note 6, 6
	drum_note 7, 3
	drum_note 7, 12
	drum_note 6, 6
	drum_note 6, 6
	drum_note 7, 9
	drum_note 7, 3
	drum_note 6, 6
	drum_note 7, 6
	drum_note 7, 12
	drum_note 8, 3
	drum_note 8, 3
	drum_note 7, 3
	drum_note 8, 3
	sound_call .phrase1
	sound_call .phrase2
	drum_note 6, 3
	drum_note 6, 3
	drum_note 7, 9
	drum_note 7, 3
	drum_note 6, 6
	drum_note 7, 6
	drum_note 7, 12
	drum_note 8, 6
	drum_note 7, 6
	drum_note 7, 6
	drum_note 8, 3
	drum_note 7, 3
	drum_note 6, 3
	drum_note 8, 3
	drum_note 7, 3
	drum_note 8, 3
	drum_note 8, 6
	drum_note 6, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 7, 9
	drum_note 7, 3
	drum_note 8, 6
	drum_note 7, 6
	drum_note 7, 12
	drum_note 8, 3
	drum_note 8, 3
	sound_call .phrase2
	drum_note 6, 3
	drum_note 6, 3
	sound_call .phrase1
	sound_call .phrase2
	drum_note 6, 3
	drum_note 6, 3
	sound_jump .loop

.phrase1:
	drum_note 7, 9
	drum_note 7, 3
	drum_note 8, 6
	drum_note 7, 6
	drum_note 7, 12
	drum_note 8, 6
	drum_note 7, 6
	drum_note 7, 9
	drum_note 7, 3
	drum_note 8, 6
	drum_note 7, 6
	drum_note 8, 6
	drum_note 6, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 7, 9
	drum_note 7, 3
	drum_note 8, 6
	drum_note 7, 6
	drum_note 7, 12
	drum_note 8, 6
	sound_ret

.phrase2:
	drum_note 7, 3
	drum_note 8, 3
	drum_note 7, 9
	drum_note 7, 3
	drum_note 8, 6
	drum_note 7, 6
	drum_note 6, 4
	drum_note 6, 2
	drum_note 6, 2
	drum_note 6, 4
	drum_note 6, 3
	drum_note 6, 3
	sound_ret
