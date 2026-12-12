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
	vibrato 14, 1, 4
	duty_cycle 2
	note_type 4, 6, 2
	sound_call .phrase1
	note C_, 4
	sound_call .phrase2
	note E_, 6
	sound_call .phrase1
	note C_, 4
	sound_call .phrase2
	note E_, 6
.loop:
	duty_cycle 2
	note_type 4, 6, 2
	octave 3
	note G_, 6
	note G_, 6
	volume_envelope 6, 4
	note G_, 12
	volume_envelope 6, 2
	sound_call .phrase2
	note E_, 6
	note F_, 6
	note F_, 6
	volume_envelope 6, 4
	note F_, 12
	volume_envelope 6, 2
	sound_call .phrase2
	note E_, 6
	note E_, 6
	note E_, 6
	volume_envelope 6, 4
	note E_, 12
	rest 16
	rest 16
	rest 4
	volume_envelope 6, 2
	note C_, 6
	note C_, 6
	volume_envelope 6, 4
	note C_, 12
	rest 16
	rest 16
	rest 4
	volume_envelope 6, 2
	note G_, 6
	note G_, 6
	volume_envelope 6, 4
	note G_, 12
	rest 16
	rest 16
	rest 4
	volume_envelope 6, 2
	note F_, 6
	note F_, 6
	volume_envelope 6, 4
	note F_, 12
	rest 16
	rest 16
	rest 4
	volume_envelope 6, 0
	note C_, 16
	note C_, 16
	note C_, 16
	note C_, 16
	note_type 16, 6, 0
	note C_, 14
	note_type 4, 6, 0
	rest 6
	volume_envelope 7, 4
	note C_, 6
	note D_, 6
	note E_, 6
	note F_, 6
	note G_, 6
	volume_envelope 7, 7
	note E_, 12
	note C_, 15
	rest 3
	volume_envelope 7, 4
	note G_, 6
	octave 4
	note_type 8, 7, 7
	note C_, 9
	octave 3
	note_type 4, 7, 7
	note B_, 12
	volume_envelope 7, 4
	octave 4
	note C_, 6
	volume_envelope 7, 7
	octave 3
	note G_, 12
	note F_, 12
	note E_, 12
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
	note_type 12, 6, 6
	note G_, 7
	note_type 4, 6, 6
	sound_call .phrase3
	rest 16
	rest 3
	sound_jump .loop

.phrase1:
	octave 4
	note C_, 4
	octave 3
	note B_, 4
	note G_, 4
	note F_, 4
	note E_, 4
	note C_, 4
	note G_, 4
	note F_, 4
	note E_, 4
	note C_, 6
	octave 2
	note B_, 6
	octave 3
	note C_, 6
	note E_, 6
	octave 4
	note C_, 4
	octave 3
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
	octave 2
	note B_, 6
	octave 3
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
	duty_cycle 2
	note_type 4, 3, 2
	octave 3
	note G_, 6
	sound_call .phrase1
	octave 3
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	octave 3
	note C_, 6
	note G_, 6
	sound_call .phrase1
	octave 3
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	octave 3
	note C_, 6
.loop:
	duty_cycle 2
	note_type 4, 3, 2
	octave 3
	note G_, 6
	sound_call .phrase1
	octave 3
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	volume_envelope 3, 4
	octave 3
	note C_, 12
	volume_envelope 5, 4
	octave 4
	note C_, 7
	rest 5
	volume_envelope 5, 2
	note C_, 6
	volume_envelope 5, 4
	note C_, 7
	rest 5
	note D_, 7
	rest 16
	rest 7
	note C_, 7
	rest 5
	volume_envelope 5, 2
	note C_, 6
	volume_envelope 5, 4
	note C_, 7
	rest 5
	octave 3
	note G_, 7
	sound_call .phrase2
	rest 9
	volume_envelope 3, 2
	sound_call .phrase3
	note C_, 6
	volume_envelope 3, 2
	note C_, 6
	volume_envelope 5, 2
	note D_, 6
	volume_envelope 3, 2
	octave 3
	note C_, 6
	octave 4
	note C_, 6
	octave 3
	note C_, 6
	sound_call .phrase3
	note C_, 6
	volume_envelope 3, 2
	note C_, 6
	volume_envelope 5, 2
	octave 3
	note G_, 6
	volume_envelope 3, 2
	note C_, 6
	octave 4
	note C_, 6
	volume_envelope 3, 4
	octave 3
	note C_, 12
	sound_call .phrase2
	rest 10
	volume_envelope 4, 6
	note G_, 6
	volume_envelope 3, 4
	octave 2
	note A#, 12
	note_type 8, 3, 4
	note A#, 11
	note_type 4, 3, 4
	rest 2
	note A#, 12
	note_type 8, 3, 4
	note A#, 11
	note_type 4, 3, 4
	rest 2
	note A#, 12
	note_type 8, 3, 4
	note A#, 11
	note_type 4, 3, 4
	rest 2
	note A#, 12
	note_type 8, 3, 4
	note A#, 9
	octave 3
	note C_, 11
	note_type 4, 3, 4
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 2
	volume_envelope 4, 6
	octave 4
	note D_, 12
	volume_envelope 3, 2
	octave 2
	note G_, 6
	octave 3
	note C_, 6
	note_type 8, 3, 4
	note G_, 11
	note_type 4, 3, 4
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 2
	octave 2
	note_type 8, 3, 4
	note G_, 11
	note_type 4, 3, 4
	rest 2
	sound_jump .loop

.phrase1:
	note C_, 6
	octave 4
	note C_, 6
	octave 3
	note C_, 6
	note B_, 6
	octave 4
	note C_, 6
	octave 3
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	octave 3
	note C_, 6
	note G_, 6
	note C_, 6
	octave 4
	note C_, 6
	octave 3
	note C_, 6
	note B_, 6
	octave 4
	note C_, 6
	sound_ret

.phrase2:
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	sound_ret

.phrase3:
	note G_, 6
	volume_envelope 5, 2
	octave 4
	note C_, 6
	volume_envelope 3, 2
	note C_, 6
	volume_envelope 5, 2
	note C_, 6
	sound_ret

Music_SnapRainbow_Ch3:
	octave 2
	note_type 16, 1, 13
	note C_, 15
	note_type 4, 1, 13
	rest 16
	rest 16
	rest 16
	pitch_slide 1, 2, D_
	note C_, 12
	octave 3
	note C_, 16
	note C_, 16
	note C_, 16
	note_type 20, 1, 13
	note C_, 7
	note_type 4, 1, 13
	rest 16
	rest 9
	octave 2
	note C_, 10
	rest 2
.loop:
	note_type 4, 1, 13
	octave 2
	note F_, 16
	note_type 8, 1, 13
	note F_, 9
	note_type 4, 1, 13
	rest 14
	note F_, 10
	rest 2
	note G_, 16
	note_type 8, 1, 13
	note G_, 9
	note_type 4, 1, 13
	rest 14
	note D_, 6
	note G_, 6
	sound_call .phrase2
	note D_, 10
	rest 2
	sound_call .phrase2
	octave 1
	note G_, 6
	note B_, 6
	octave 2
	sound_call .phrase2
	note E_, 10
	rest 2
	sound_call .phrase2
	pitch_slide 1, 2, D#
	note D_, 10
	rest 2
	note C_, 16
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 14
	note G_, 10
	rest 2
	note C_, 16
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 14
	note D_, 11
	rest 1
	note_type 12, 1, 13
	note C_, 11
	note_type 4, 1, 13
	rest 16
	rest 16
	rest 7
	note_type 12, 1, 13
	note C_, 11
	note_type 4, 1, 13
	rest 16
	rest 16
	rest 7
	note_type 12, 1, 13
	note C_, 7
	note_type 4, 1, 13
	rest 15
	note_type 12, 1, 13
	note C_, 7
	note_type 4, 1, 13
	rest 15
	note_type 12, 1, 13
	note C_, 7
	note_type 4, 1, 13
	rest 15
	note_type 12, 1, 13
	note C_, 7
	note_type 4, 1, 13
	rest 15
	sound_call .phrase1
	note G_, 10
	rest 2
	octave 1
	note B_, 6
	octave 2
	note C_, 10
	rest 2
	note G_, 10
	rest 2
	octave 1
	note B_, 10
	rest 2
	octave 2
	sound_call .phrase1
	note G_, 10
	rest 2
	octave 1
	note B_, 6
	octave 2
	note C_, 9
	rest 3
	note_type 8, 1, 13
	pitch_slide 1, 2, F_
	note G_, 11
	note_type 4, 1, 13
	rest 2
	sound_jump .loop

.phrase1:
	note C_, 15
	rest 3
	note G_, 10
	rest 2
	octave 1
	note B_, 6
	octave 2
	note C_, 15
	rest 3
	note G_, 10
	rest 2
	octave 1
	note B_, 6
	octave 2
	note C_, 15
	rest 3
	sound_ret

.phrase2:
	note C_, 16
	note_type 8, 1, 13
	note C_, 9
	note_type 4, 1, 13
	rest 2
	note F_, 12
	sound_ret

Music_SnapRainbow_Ch4:
	toggle_noise 7
	drum_speed 4
	sound_call .phrase3
	drum_note 12, 16
	rest 2
	drum_note 12, 12
	drum_note 10, 12
	sound_call .phrase3
	drum_note 12, 16
	rest 2
	drum_note 10, 12
	drum_note 1, 12
.loop:
	sound_call .phrase1
	sound_call .phrase2
	drum_note 1, 6
	drum_note 4, 6
	sound_call .phrase1
	sound_call .phrase2
	drum_note 1, 6
	drum_note 4, 6
	drum_note 12, 6
	sound_call .phrase4
	drum_note 12, 12
	drum_note 9, 6
	sound_call .phrase4
	drum_note 12, 6
	drum_note 8, 6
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
	drum_note 12, 6
	drum_note 4, 6
	drum_note 12, 12
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 7, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 4, 12
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 12, 12
	drum_note 7, 6
	drum_note 7, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 9, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 7, 6
	drum_note 12, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 12, 6
	drum_note 4, 12
	drum_note 4, 6
	drum_note 12, 6
	drum_note 7, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 7, 6
	drum_note 7, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 4, 6
	sound_jump .loop

.phrase1:
	drum_note 12, 6
	drum_note 7, 6
	drum_note 7, 6
	drum_note 12, 6
	drum_note 7, 12
	drum_note 12, 12
	drum_note 1, 6
	drum_note 7, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 12
	drum_note 12, 12
	drum_note 1, 6
	drum_note 8, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 4, 6
	drum_note 12, 6
	drum_note 4, 6
	drum_note 4, 6
	drum_note 12, 12
	drum_note 1, 6
	sound_ret

.phrase2:
	drum_note 7, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 7, 6
	drum_note 12, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 7, 3
	drum_note 4, 3
	drum_note 7, 3
	drum_note 12, 6
	drum_note 8, 6
	sound_ret

.phrase3:
	drum_note 9, 16
	rest 2
	drum_note 12, 16
	rest 2
	drum_note 12, 12
	drum_note 1, 12
	drum_note 9, 16
	rest 2
	sound_ret

.phrase4:
	drum_note 7, 6
	drum_note 4, 6
	drum_note 8, 6
	drum_note 12, 6
	drum_note 7, 6
	drum_note 12, 12
	drum_note 8, 6
	drum_note 4, 6
	sound_ret
