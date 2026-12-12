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
.loop:
	duty_cycle 2
	note_type 4, 6, 4
	octave 3
	sound_call .phrase1
	note G_, 12
	note F_, 12
	sound_call .phrase1
	note G_, 12
	note F_, 12
	note_type 8, 6, 4
	note E_, 9
	note_type 4, 6, 4
	rest 6
	note_type 8, 6, 4
	note G_, 9
	note_type 4, 6, 4
	rest 6
	note_type 8, 6, 4
	note A_, 9
	note_type 4, 6, 4
	rest 6
	note_type 8, 6, 4
	note B_, 9
	note_type 4, 6, 4
	rest 6
	note_type 8, 6, 4
	note E_, 9
	note_type 4, 6, 4
	rest 6
	note_type 8, 6, 4
	note G_, 9
	note_type 4, 6, 4
	rest 6
	note_type 8, 6, 4
	note A_, 9
	note_type 4, 6, 4
	rest 6
	note_type 8, 6, 4
	note B_, 9
	note_type 4, 6, 4
	rest 6
	volume_envelope 6, 2
	note E_, 3
	volume_envelope 7, 4
	note G_, 3
	note A_, 3
	note B_, 3
	octave 4
	note C_, 3
	note D_, 3
	note C_, 3
	octave 3
	note B_, 3
	note A_, 6
	note G_, 3
	note A_, 6
	note E_, 6
	note G_, 7
	rest 8
	octave 4
	note C_, 7
	rest 5
	octave 3
	note_type 8, 6, 4
	note B_, 9
	octave 4
	note_type 4, 7, 4
	note F_, 6
	note E_, 6
	note D_, 3
	note E_, 6
	note C_, 6
	octave 3
	note G_, 3
	note_type 8, 6, 4
	sound_call .phrase2
	volume_envelope 7, 4
	octave 4
	note G_, 1
	note F_, 1
	note E_, 1
	note D_, 1
	note C_, 1
	volume_envelope 6, 4
	octave 3
	note B_, 1
	note A_, 1
	note G_, 2
	rest 3
	note_type 8, 6, 4
	note E_, 9
	note_type 4, 6, 4
	rest 6
	note_type 8, 6, 4
	sound_call .phrase2
	volume_envelope 7, 4
	octave 4
	note G_, 2
	rest 1
	volume_envelope 6, 4
	note A_, 2
	rest 4
	volume_envelope 7, 4
	note G_, 2
	rest 1
	octave 3
	note_type 8, 6, 4
	note E_, 9
	note_type 4, 6, 4
	rest 6
	note_type 8, 6, 4
	note G_, 9
	note_type 4, 6, 4
	rest 6
	note_type 8, 6, 4
	note A_, 9
	note_type 4, 6, 4
	rest 6
	note_type 8, 6, 4
	note B_, 9
	note_type 4, 6, 4
	rest 6
	sound_jump .loop

.phrase1:
	note E_, 12
	note F_, 12
	note G_, 12
	octave 4
	note C_, 12
	octave 3
	note B_, 12
	note A_, 12
	sound_ret

.phrase2:
	note G_, 9
	note_type 4, 6, 4
	rest 6
	note_type 8, 6, 4
	note A_, 9
	note_type 4, 6, 4
	rest 6
	note B_, 12
	sound_ret

Music_SnapCameraCheck_Ch2:
.loop:
	duty_cycle 2
	octave 3
	note_type 12, 3, 0
	note E_, 16
	note F_, 16
	note G_, 16
	note_type 8, 3, 6
	note A_, 12
	note_type 4, 4, 4
	note B_, 12
	octave 4
	note C_, 12
	octave 3
	note G_, 12
	rest 16
	rest 16
	rest 16
	volume_envelope 5, 4
	note G_, 7
	rest 16
	rest 1
	note G_, 7
	rest 5
	volume_envelope 4, 3
	note E_, 9
	note C_, 9
	volume_envelope 4, 2
	octave 2
	note G_, 6
	volume_envelope 4, 4
	octave 3
	note C_, 12
	rest 12
	volume_envelope 4, 3
	note E_, 9
	volume_envelope 4, 2
	note C_, 3
	volume_envelope 5, 4
	note G_, 6
	volume_envelope 4, 2
	octave 2
	note G_, 6
	volume_envelope 4, 4
	octave 3
	note E_, 12
	volume_envelope 5, 4
	note G_, 7
	rest 5
	volume_envelope 4, 4
	note C_, 12
	note_type 8, 3, 6
	note G_, 12
	note_type 4, 4, 4
	note E_, 12
	note D_, 12
	volume_envelope 5, 4
	note G_, 7
	rest 5
	volume_envelope 4, 4
	note F_, 12
	volume_envelope 5, 4
	note G_, 7
	rest 5
	volume_envelope 4, 3
	note E_, 9
	note G_, 9
	volume_envelope 4, 2
	note F_, 6
	volume_envelope 4, 4
	note E_, 12
	note C_, 12
	volume_envelope 4, 3
	note E_, 9
	volume_envelope 4, 2
	note G_, 3
	volume_envelope 5, 4
	note G_, 6
	volume_envelope 4, 2
	note F_, 6
	volume_envelope 4, 4
	note E_, 12
	volume_envelope 5, 4
	note G_, 7
	sound_call .phrase1
	volume_envelope 4, 4
	note C_, 12
	note C_, 12
	rest 12
	volume_envelope 5, 4
	note G_, 7
	rest 16
	rest 1
	note G_, 7
	sound_call .phrase1
	volume_envelope 4, 4
	note C_, 12
	rest 16
	rest 8
	volume_envelope 5, 4
	note G_, 7
	rest 16
	rest 1
	note G_, 7
	rest 5
	sound_jump .loop

.phrase1:
	rest 5
	volume_envelope 4, 3
	note C_, 9
	octave 2
	note G_, 9
	volume_envelope 4, 2
	octave 3
	note E_, 6
	sound_ret

Music_SnapCameraCheck_Ch3:
.loop:
	note_type 4, 1, 13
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
	sound_call .phrase1
	sound_call .phrase2
	rest 3
	octave 2
	sound_call .phrase1
	sound_call .phrase2
	rest 3
	octave 2
	sound_call .phrase1
	sound_call .phrase2
	rest 3
	sound_jump .loop

.phrase1:
	note C_, 9
	note C_, 9
	note E_, 6
	note D_, 9
	rest 3
	note G_, 9
	rest 3
	note C_, 9
	note C_, 9
	note E_, 6
	note D_, 9
	rest 3
	octave 1
	note B_, 9
	rest 3
	octave 2
	note C_, 9
	note C_, 9
	note E_, 6
	note D_, 9
	rest 3
	note G_, 9
	rest 3
	note C_, 9
	sound_ret

.phrase2:
	note C_, 9
	note E_, 6
	note D_, 9
	rest 3
	octave 1
	note G_, 9
	sound_ret

Music_SnapCameraCheck_Ch4:
	toggle_noise 7
	drum_speed 4
.loop:
	drum_note 7, 16
	rest 2
	drum_note 7, 6
	sound_call .phrase2
	drum_note 4, 15
	drum_note 7, 3
	drum_note 7, 9
	drum_note 7, 3
	sound_call .phrase2
	drum_note 7, 6
	sound_call .phrase1
	drum_note 7, 6
	drum_note 7, 16
	rest 2
	drum_note 7, 6
	drum_note 7, 6
	drum_note 8, 3
	drum_note 7, 9
	drum_note 7, 12
	drum_note 4, 12
	drum_note 4, 6
	sound_call .phrase1
	drum_note 7, 6
	drum_note 7, 16
	rest 2
	drum_note 7, 6
	drum_note 7, 9
	drum_note 7, 9
	drum_note 7, 12
	drum_note 4, 12
	drum_note 4, 6
	sound_jump .loop

.phrase1:
	drum_note 7, 9
	drum_note 7, 9
	drum_note 7, 6
	drum_note 7, 16
	rest 2
	drum_note 7, 6
	drum_note 7, 9
	drum_note 7, 9
	drum_note 7, 12
	drum_note 4, 12
	drum_note 4, 6
	drum_note 7, 9
	drum_note 7, 9
	drum_note 7, 6
	drum_note 7, 16
	rest 2
	drum_note 7, 6
	drum_note 7, 9
	drum_note 7, 9
	drum_note 7, 12
	drum_note 4, 12
	drum_note 4, 6
	drum_note 7, 9
	drum_note 7, 9
	sound_ret

.phrase2:
	drum_note 7, 16
	rest 2
	drum_note 4, 6
	drum_note 7, 9
	drum_note 7, 9
	drum_note 7, 6
	drum_note 7, 16
	rest 2
	sound_ret
