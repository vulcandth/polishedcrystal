; Pokémon Snap — Rainbow
; Music by Ikuko Mimori

Music_SnapRainbow:
	channel_count 4
	channel 1, Music_SnapRainbow_Ch1
	channel 2, Music_SnapRainbow_Ch2
	channel 3, Music_SnapRainbow_Ch3
	channel 4, Music_SnapRainbow_Ch4

Music_SnapRainbow_Ch1:
	tempo 154
	volume 7, 7
	vibrato 10, 2, 4
	duty_cycle 2
	note_type 4, 8, 2
	sound_call .phrase1
	note C_, 4
	sound_call .phrase2
	note E_, 6
	sound_call .phrase1
	note C_, 4
	sound_call .phrase2
	note E_, 6
.loop:
	duty_cycle 1
	note_type 4, 11, 2
	octave 4
	note G_, 6
	volume_envelope 10, 2
	note G_, 6
	volume_envelope 8, 4
	note G_, 12
	duty_cycle 2
	volume_envelope 8, 2
	sound_call .phrase2
	note E_, 6
	duty_cycle 1
	volume_envelope 11, 2
	note F_, 6
	volume_envelope 10, 2
	note F_, 6
	volume_envelope 8, 4
	note F_, 12
	duty_cycle 2
	volume_envelope 8, 2
	sound_call .phrase2
	note E_, 6
	duty_cycle 1
	volume_envelope 11, 2
	note E_, 6
	volume_envelope 10, 2
	note E_, 6
	volume_envelope 8, 4
	note E_, 12
	rest 16
	rest 16
	rest 4
	volume_envelope 11, 2
	note C_, 6
	volume_envelope 10, 2
	note C_, 6
	volume_envelope 8, 4
	note C_, 12
	rest 16
	rest 16
	rest 4
	volume_envelope 11, 2
	note G_, 6
	volume_envelope 10, 2
	note G_, 6
	volume_envelope 8, 4
	note G_, 12
	rest 16
	rest 16
	rest 4
	volume_envelope 11, 2
	note F_, 6
	volume_envelope 10, 2
	note F_, 6
	volume_envelope 8, 4
	note F_, 12
	rest 16
	rest 16
	rest 4
	duty_cycle 2
	volume_envelope 6, 7
	note C_, 16
	note C_, 16
	note C_, 16
	note C_, 16
	note_type 16, 6, 7
	note C_, 14
	note_type 4, 6, 7
	rest 6
	volume_envelope 10, 4
	note C_, 6
	note D_, 6
	note E_, 6
	note F_, 6
	note G_, 6
	volume_envelope 10, 7
	note E_, 12
	note C_, 15
	rest 3
	volume_envelope 10, 4
	note G_, 6
	octave 5
	note_type 8, 9, 7
	note C_, 9
	octave 4
	note_type 4, 10, 7
	note B_, 12
	volume_envelope 10, 4
	octave 5
	note C_, 6
	volume_envelope 10, 7
	octave 4
	note G_, 12
	note F_, 12
	volume_envelope 11, 7
	note E_, 12
	volume_envelope 10, 7
	note C_, 16
	note C_, 16
	note C_, 16
	note C_, 15
	sound_call .phrase3
	rest 16
	rest 16
	rest 16
	rest 16
	rest 9
	note_type 12, 6, 7
	note G_, 7
	note_type 4, 6, 7
	sound_call .phrase3
	rest 16
	rest 3
	sound_jump .loop

.phrase1:
	octave 5
	note C_, 4
	octave 4
	note B_, 4
	note G_, 4
	note F_, 4
	note E_, 4
	note C_, 4
	note G_, 4
	note F_, 4
	note E_, 4
	note C_, 6
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	note E_, 6
	octave 5
	note C_, 4
	octave 4
	note B_, 4
	note G_, 4
	note F_, 4
	note E_, 4
	sound_ret

.phrase2:
	note G_, 4
	note F_, 4
	note E_, 4
	note C_, 6
	octave 3
	note B_, 6
	octave 4
	note C_, 6
	sound_ret

.phrase3:
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	sound_ret

Music_SnapRainbow_Ch2:
	vibrato 10, 2, 4
	duty_cycle 1
	note_type 4, 5, 2
	octave 4
	note G_, 6
	sound_call .phrase1
	octave 4
	note G_, 6
	note C_, 6
	octave 5
	note C_, 6
	octave 4
	note C_, 6
	note G_, 6
	sound_call .phrase1
	octave 4
	note G_, 6
	note C_, 6
	octave 5
	note C_, 6
	octave 4
	note C_, 6
.loop:
	duty_cycle 1
	note_type 4, 5, 2
	octave 4
	note G_, 6
	sound_call .phrase1
	octave 4
	note G_, 6
	note C_, 6
	octave 5
	note C_, 6
	octave 4
	note C_, 12
	duty_cycle 0
	volume_envelope 6, 2
	note C_, 3
	rest 9
	note C_, 3
	rest 3
	note C_, 3
	rest 9
	note D_, 3
	rest 16
	rest 11
	note C_, 3
	rest 9
	note C_, 3
	rest 3
	note C_, 3
	rest 9
	octave 3
	note G_, 3
	sound_call .phrase3
	rest 13
	duty_cycle 1
	volume_envelope 5, 2
	octave 4
	sound_call .phrase2
	duty_cycle 1
	volume_envelope 5, 2
	octave 5
	note C_, 6
	duty_cycle 0
	volume_envelope 6, 2
	octave 4
	note D_, 3
	rest 3
	duty_cycle 1
	volume_envelope 5, 2
	note C_, 6
	octave 5
	note C_, 6
	octave 4
	note C_, 6
	sound_call .phrase2
	duty_cycle 1
	volume_envelope 5, 2
	octave 5
	note C_, 6
	duty_cycle 0
	volume_envelope 6, 2
	octave 3
	note G_, 3
	rest 3
	duty_cycle 1
	volume_envelope 5, 2
	octave 4
	note C_, 6
	octave 5
	note C_, 6
	octave 4
	note C_, 12
	sound_call .phrase3
	rest 10
	volume_envelope 4, 7
	octave 3
	note G_, 6
	volume_envelope 5, 2
	note A#, 12
	note_type 8, 5, 2
	note A#, 11
	note_type 4, 5, 2
	rest 2
	note A#, 12
	note_type 8, 5, 2
	note A#, 11
	note_type 4, 5, 2
	rest 2
	note A#, 12
	note_type 8, 5, 2
	note A#, 11
	note_type 4, 5, 2
	rest 2
	note A#, 12
	note_type 8, 5, 2
	note A#, 9
	octave 4
	note C_, 11
	note_type 4, 5, 2
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 2
	volume_envelope 4, 7
	note D_, 12
	volume_envelope 5, 2
	octave 3
	note G_, 3
	note B_, 3
	octave 4
	note C_, 3
	note E_, 3
	note_type 8, 5, 2
	note G_, 11
	note_type 4, 5, 2
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 2
	octave 3
	note_type 8, 5, 2
	note G_, 11
	note_type 4, 5, 2
	rest 2
	sound_jump .loop

.phrase1:
	note C_, 6
	octave 5
	note C_, 6
	octave 4
	note C_, 6
	note B_, 6
	octave 5
	note C_, 6
	octave 4
	note G_, 6
	note C_, 6
	octave 5
	note C_, 6
	octave 4
	note C_, 6
	note G_, 6
	note C_, 6
	octave 5
	note C_, 6
	octave 4
	note C_, 6
	note B_, 6
	octave 5
	note C_, 6
	sound_ret

.phrase2:
	note G_, 6
	duty_cycle 0
	volume_envelope 6, 2
	note C_, 3
	rest 3
	duty_cycle 1
	volume_envelope 5, 2
	octave 5
	note C_, 6
	duty_cycle 0
	volume_envelope 6, 2
	octave 4
	note C_, 3
	rest 3
	note C_, 3
	rest 3
	sound_ret

.phrase3:
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	sound_ret

Music_SnapRainbow_Ch3:
	octave 2
	note_type 16, 1, 3
	note C_, 15
	note_type 4, 1, 3
	rest 16
	rest 16
	rest 16
	pitch_slide 1, 2, D_
	note C_, 12
	octave 3
	note C_, 16
	note C_, 16
	note C_, 16
	note_type 20, 1, 3
	note C_, 7
	note_type 4, 1, 3
	rest 16
	rest 9
	octave 2
	note C_, 10
	rest 2
.loop:
	note_type 4, 1, 3
	octave 2
	note F_, 16
	note_type 8, 1, 3
	note F_, 9
	note_type 4, 1, 3
	rest 14
	note F_, 10
	rest 2
	note G_, 16
	note_type 8, 1, 3
	note G_, 9
	note_type 4, 1, 3
	rest 14
	note D_, 6
	note G_, 6
	note C_, 16
	note_type 8, 1, 3
	note C_, 9
	note_type 4, 1, 3
	rest 2
	volume_envelope 1, 0
	note F_, 12
	volume_envelope 1, 3
	note D_, 10
	sound_call .phrase2
	volume_envelope 1, 3
	octave 1
	note G_, 6
	note B_, 6
	octave 2
	note C_, 16
	note_type 8, 1, 3
	note C_, 9
	note_type 4, 1, 3
	rest 2
	volume_envelope 1, 0
	note F_, 12
	volume_envelope 1, 3
	note E_, 10
	sound_call .phrase2
	volume_envelope 1, 3
	pitch_slide 1, 2, D#
	note D_, 10
	rest 2
	note C_, 16
	note_type 8, 1, 3
	note C_, 9
	note_type 4, 1, 3
	rest 14
	note G_, 10
	rest 2
	note C_, 16
	note_type 8, 1, 3
	note C_, 9
	note_type 4, 1, 3
	rest 14
	note D_, 11
	rest 1
	note_type 12, 1, 3
	note C_, 11
	note_type 4, 1, 3
	rest 16
	rest 16
	rest 7
	note_type 12, 1, 3
	note C_, 11
	note_type 4, 1, 3
	rest 16
	rest 16
	rest 7
	note_type 12, 1, 3
	note C_, 7
	note_type 4, 1, 3
	rest 15
	note_type 12, 1, 3
	note C_, 7
	note_type 4, 1, 3
	rest 15
	note_type 12, 1, 3
	note C_, 7
	note_type 4, 1, 3
	rest 15
	note_type 12, 1, 3
	note C_, 7
	note_type 4, 1, 3
	rest 15
	note C_, 15
	sound_call .phrase1
	rest 3
	note G_, 10
	rest 2
	octave 1
	note B_, 5
	rest 1
	octave 2
	note C_, 10
	rest 2
	note G_, 10
	rest 2
	octave 1
	note B_, 10
	rest 2
	octave 2
	note C_, 15
	sound_call .phrase1
	rest 3
	note G_, 10
	rest 2
	octave 1
	note B_, 5
	rest 1
	octave 2
	note C_, 6
	rest 6
	note_type 8, 1, 3
	pitch_slide 1, 2, F_
	note G_, 11
	note_type 4, 1, 3
	rest 2
	sound_jump .loop

.phrase1:
	rest 3
	note G_, 10
	rest 2
	octave 1
	note B_, 5
	rest 1
	octave 2
	note C_, 15
	rest 3
	note G_, 10
	rest 2
	octave 1
	note B_, 5
	rest 1
	octave 2
	note C_, 15
	sound_ret

.phrase2:
	rest 2
	note C_, 16
	note_type 8, 1, 3
	note C_, 9
	note_type 4, 1, 3
	rest 2
	volume_envelope 1, 0
	note F_, 12
	sound_ret

Music_SnapRainbow_Ch4:
	toggle_noise 7
	drum_speed 4
	sound_call .phrase2
	drum_note 12, 16
	rest 2
	drum_note 12, 12
	drum_note 10, 12
	sound_call .phrase2
	drum_note 12, 16
	rest 2
	drum_note 10, 12
	drum_note 1, 12
.loop:
	sound_call .phrase1
	sound_call .phrase3
	drum_note 1, 6
	drum_note 6, 6
	sound_call .phrase1
	sound_call .phrase3
	drum_note 1, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 12, 6
	sound_call .phrase4
	drum_note 12, 12
	drum_note 9, 6
	sound_call .phrase4
	drum_note 12, 6
	drum_note 8, 2
	drum_note 8, 1
	drum_note 8, 1
	drum_note 8, 2
	drum_note 9, 6
	drum_note 7, 6
	drum_note 12, 12
	drum_note 12, 12
	drum_note 12, 6
	drum_note 7, 6
	drum_note 12, 12
	drum_note 12, 12
	drum_note 9, 6
	drum_note 7, 6
	drum_note 12, 12
	drum_note 12, 12
	drum_note 12, 6
	drum_note 7, 6
	drum_note 12, 12
	drum_note 12, 2
	drum_note 5, 1
	drum_note 6, 1
	drum_note 6, 2
	drum_note 6, 2
	drum_note 5, 1
	drum_note 5, 1
	drum_note 5, 2
	drum_note 12, 12
	drum_note 7, 6
	drum_note 6, 6
	drum_note 12, 6
	drum_note 6, 6
	drum_note 12, 6
	drum_note 6, 6
	drum_note 6, 6
	drum_note 6, 6
	drum_note 12, 6
	drum_note 7, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 6, 12
	drum_note 6, 6
	drum_note 12, 6
	drum_note 6, 6
	drum_note 12, 12
	drum_note 7, 6
	drum_note 7, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 9, 6
	drum_note 6, 6
	drum_note 6, 6
	drum_note 7, 6
	drum_note 12, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 6, 6
	drum_note 4, 6
	drum_note 6, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 12, 3
	drum_note 6, 3
	drum_note 6, 3
	drum_note 6, 9
	drum_note 6, 6
	drum_note 12, 3
	drum_note 6, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 7, 6
	drum_note 7, 6
	drum_note 12, 6
	drum_note 6, 2
	drum_note 4, 1
	drum_note 4, 1
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 1
	drum_note 4, 1
	drum_note 4, 2
	sound_jump .loop

.phrase1:
	drum_note 12, 6
	drum_note 7, 6
	drum_note 7, 6
	drum_note 12, 6
	drum_note 7, 3
	drum_note 6, 6
	drum_note 6, 3
	drum_note 12, 12
	drum_note 1, 6
	drum_note 7, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 6, 6
	drum_note 12, 6
	drum_note 6, 3
	drum_note 6, 6
	drum_note 6, 3
	drum_note 12, 12
	drum_note 1, 2
	drum_note 8, 1
	drum_note 8, 1
	drum_note 8, 2
	drum_note 8, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 6, 6
	drum_note 12, 6
	drum_note 6, 6
	drum_note 6, 6
	drum_note 12, 12
	drum_note 1, 6
	drum_note 7, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 7, 2
	drum_note 6, 2
	drum_note 6, 2
	drum_note 12, 3
	drum_note 7, 3
	drum_note 7, 3
	sound_ret

.phrase2:
	drum_note 9, 16
	rest 2
	drum_note 12, 16
	rest 2
	drum_note 12, 12
	drum_note 1, 12
	drum_note 9, 16
	rest 2
	sound_ret

.phrase3:
	drum_note 7, 3
	drum_note 6, 3
	drum_note 7, 3
	drum_note 12, 2
	drum_note 8, 1
	drum_note 8, 1
	drum_note 8, 2
	drum_note 8, 6
	sound_ret

.phrase4:
	drum_note 7, 6
	drum_note 6, 6
	drum_note 8, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 12, 12
	drum_note 8, 6
	drum_note 6, 6
	sound_ret
