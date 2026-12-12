; Pokémon Snap — Volcano
; Music by Ikuko Mimori

Music_SnapVolcano:
	channel_count 4
	channel 1, Music_SnapVolcano_Ch1
	channel 2, Music_SnapVolcano_Ch2
	channel 3, Music_SnapVolcano_Ch3
	channel 4, Music_SnapVolcano_Ch4

Music_SnapVolcano_Ch1:
	tempo 133
	volume 7, 7
	vibrato 14, 1, 4
.loop:
	note_type 4, 8, 3
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 4
	duty_cycle 2
	volume_envelope 3, 1
	octave 3
	pitch_slide 1, 3, C_
	note D_, 2
	volume_envelope 4, 1
	pitch_slide 1, 3, C_
	note D_, 2
	pitch_slide 1, 3, C_
	note D_, 2
	octave 2
	pitch_slide 1, 2, F#
	note G#, 2
	rest 16
	rest 16
	rest 16
	rest 4
	volume_envelope 3, 1
	octave 3
	pitch_slide 1, 3, C_
	sound_call .phrase2
	rest 16
	rest 16
	rest 16
	rest 16
	rest 9
	volume_envelope 3, 1
	pitch_slide 1, 2, F#
	note G#, 2
	rest 1
	pitch_slide 1, 2, F#
	sound_call .phrase5
	pitch_slide 1, 2, F#
	sound_call .phrase5
	sound_call .phrase8
	octave 2
	pitch_slide 1, 2, F#
	note G#, 2
	rest 1
	volume_envelope 3, 1
	pitch_slide 1, 2, F#
	note G#, 2
	rest 16
	rest 16
	rest 8
	octave 3
	pitch_slide 1, 3, C_
	sound_call .phrase2
	rest 16
	rest 16
	rest 5
	volume_envelope 3, 1
	octave 3
	pitch_slide 1, 3, C_
	note D_, 2
	sound_call .phrase7
	pitch_slide 1, 3, C_
	note D_, 2
	rest 16
	rest 9
	volume_envelope 3, 1
	pitch_slide 1, 3, C_
	sound_call .phrase2
	rest 16
	rest 16
	rest 5
	volume_envelope 3, 1
	pitch_slide 1, 2, F#
	note G#, 2
	volume_envelope 4, 1
	octave 3
	pitch_slide 1, 3, C_
	note D_, 2
	octave 2
	pitch_slide 1, 2, F#
	note G#, 2
	octave 3
	pitch_slide 1, 3, C_
	note D_, 2
	pitch_slide 1, 3, C_
	note D_, 2
	volume_envelope 3, 1
	pitch_slide 1, 3, C_
	note D_, 2
	volume_envelope 6, 0
	note A_, 16
	note A_, 16
	note A_, 15
	rest 1
	note_type 20, 6, 0
	note E_, 7
	note_type 4, 6, 0
	rest 1
	volume_envelope 6, 6
	note G_, 8
	rest 1
	note D_, 7
	sound_call .phrase4
	rest 13
	volume_envelope 6, 2
	note A_, 2
	octave 4
	note C_, 2
	note D_, 2
	note E_, 2
	note D_, 2
	volume_envelope 6, 3
	note C_, 10
	rest 1
	volume_envelope 3, 1
	octave 3
	pitch_slide 1, 3, C_
	note D_, 2
	rest 7
	volume_envelope 4, 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	volume_envelope 3, 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 13
	volume_envelope 4, 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	volume_envelope 3, 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	volume_envelope 4, 1
	octave 2
	pitch_slide 1, 2, F#
	note G#, 2
	rest 1
	volume_envelope 3, 1
	octave 3
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	volume_envelope 6, 0
	note A_, 16
	note A_, 16
	note A_, 15
	rest 1
	note_type 20, 6, 0
	note G_, 7
	note_type 4, 6, 0
	rest 1
	volume_envelope 6, 6
	note D_, 8
	rest 1
	note E_, 7
	sound_call .phrase4
	rest 16
	rest 9
	volume_envelope 6, 2
	note A_, 2
.repeat1:
	octave 4
	note C_, 2
	octave 3
	note A_, 2
	octave 4
	note C_, 2
	octave 3
	note A_, 2
	octave 4
	note C_, 2
	octave 3
	note A_, 2
	octave 4
	note C_, 2
	octave 3
	note A_, 2
	sound_loop 2, .repeat1
	octave 4
	note C_, 5
	sound_call .phrase8
	volume_envelope 3, 1
	octave 2
	pitch_slide 1, 2, F#
	note G#, 2
	rest 1
	volume_envelope 6, 2
	sound_call .phrase3
	rest 7
	volume_envelope 6, 2
	sound_call .phrase3
	rest 7
	volume_envelope 6, 2
	sound_call .phrase3
	rest 1
	volume_envelope 4, 1
	octave 2
	pitch_slide 1, 2, F#
	note G#, 2
	rest 1
	volume_envelope 3, 1
	octave 3
	pitch_slide 1, 3, C_
	sound_call .phrase1
	octave 3
	note A_, 3
	volume_envelope 6, 3
	note F_, 8
	rest 1
	volume_envelope 4, 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	pitch_slide 1, 3, C_
	sound_call .phrase1
	octave 3
	note A_, 3
	volume_envelope 6, 3
	note F_, 8
	sound_call .phrase7
	volume_envelope 6, 2
	sound_call .phrase3
	sound_call .phrase7
	volume_envelope 6, 6
	note C_, 16
	note C_, 7
	rest 1
	note D_, 16
	note D_, 7
	rest 1
	volume_envelope 6, 0
	note E_, 16
	note_type 8, 6, 0
	note E_, 15
	note_type 4, 6, 0
	rest 2
	volume_envelope 5, 0
	octave 2
	note A_, 16
	note A_, 16
	note A_, 16
	note_type 20, 5, 0
	note A_, 7
	note_type 4, 5, 0
	rest 1
	volume_envelope 4, 1
	octave 3
	pitch_slide 1, 3, C_
	note D_, 2
	pitch_slide 1, 3, C_
	note D_, 2
	pitch_slide 1, 3, C_
	note D_, 2
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	octave 2
	pitch_slide 1, 2, F#
	note G#, 2
	rest 16
	rest 16
	rest 2
	pitch_slide 1, 2, G_
	sound_call .phrase6
	rest 16
	rest 16
	rest 16
	rest 16
	volume_envelope 4, 1
	octave 2
	pitch_slide 1, 2, G_
	sound_call .phrase6
	rest 4
	pitch_slide 1, 3, E_
	note F#, 2
	rest 16
	rest 6
	sound_jump .loop

.phrase1:
	note D_, 2
	rest 1
	volume_envelope 6, 2
	octave 4
	note E_, 6
	octave 3
	note A_, 3
	octave 4
	note C_, 6
	note E_, 6
	octave 3
	note A_, 3
	octave 4
	note D#, 3
	note C_, 3
	octave 3
	note A_, 3
	volume_envelope 6, 3
	note F_, 8
	rest 1
	volume_envelope 4, 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	volume_envelope 6, 2
	octave 4
	note E_, 6
	octave 3
	note A_, 3
	octave 4
	note C_, 6
	note E_, 6
	octave 3
	note A_, 3
	octave 4
	note D#, 3
	note C_, 3
	sound_ret

.phrase2:
	note D_, 2
	rest 1
	volume_envelope 4, 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	octave 2
	pitch_slide 1, 2, F#
	note G#, 2
	rest 1
	pitch_slide 1, 2, F#
	note G#, 2
	rest 1
	pitch_slide 1, 2, F#
	note G#, 2
	rest 1
	pitch_slide 1, 2, F#
	note G#, 2
	sound_ret

.phrase3:
	octave 4
	note E_, 6
	octave 3
	note A_, 3
	octave 4
	note C_, 6
	note E_, 6
	octave 3
	note A_, 3
	octave 4
	note D#, 3
	note C_, 3
	octave 3
	note A_, 3
	volume_envelope 6, 3
	note F_, 8
	sound_ret

.phrase4:
	rest 2
	volume_envelope 4, 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	volume_envelope 3, 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 7
	volume_envelope 4, 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	volume_envelope 3, 1
	pitch_slide 1, 3, C_
	note D_, 2
	sound_ret

.phrase5:
	note G#, 2
	rest 1
	volume_envelope 4, 1
	octave 3
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	volume_envelope 3, 1
	octave 2
	pitch_slide 1, 2, F#
	note G#, 2
	rest 1
	sound_ret

.phrase6:
	note A_, 2
	rest 10
	volume_envelope 3, 1
	octave 3
	pitch_slide 1, 3, E_
	note F#, 2
	rest 7
	pitch_slide 1, 3, E_
	note F#, 2
	rest 7
	pitch_slide 1, 3, E_
	note F#, 2
	sound_ret

.phrase7:
	rest 1
	volume_envelope 4, 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	sound_ret

.phrase8:
	volume_envelope 4, 1
	octave 3
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	pitch_slide 1, 3, C_
	note D_, 2
	rest 1
	sound_ret

Music_SnapVolcano_Ch2:
.loop:
	note_type 4, 8, 3
.repeat1:
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	sound_loop 2, .repeat1
	duty_cycle 2
	volume_envelope 4, 1
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 1
	octave 2
	pitch_slide 1, 2, C#
	sound_call .phrase1
	octave 2
	pitch_slide 1, 2, C#
	sound_call .phrase4
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 1
	octave 2
	pitch_slide 1, 2, C#
	sound_call .phrase1
	octave 2
	pitch_slide 1, 2, C#
	sound_call .phrase4
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 1
	octave 2
	pitch_slide 1, 2, C#
	sound_call .phrase1
	octave 2
	pitch_slide 1, 2, C#
	sound_call .phrase4
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 1
	octave 2
	pitch_slide 1, 2, C#
	sound_call .phrase1
	octave 2
	pitch_slide 1, 2, C#
	sound_call .phrase4
	volume_envelope 4, 0
	octave 3
	note E_, 16
	note E_, 16
	note E_, 15
	rest 1
	note_type 20, 4, 0
	note C_, 7
	note_type 4, 4, 0
	rest 1
	volume_envelope 4, 6
	note D_, 8
	rest 1
	octave 2
	note A_, 6
	volume_envelope 4, 1
	pitch_slide 1, 2, C#
	sound_call .phrase1
	octave 2
	pitch_slide 1, 2, C#
	sound_call .phrase4
	volume_envelope 4, 0
	octave 3
	note E_, 16
	note E_, 16
	note E_, 15
	rest 1
	note_type 20, 4, 0
	note D_, 7
	note_type 4, 4, 0
	rest 1
	volume_envelope 4, 6
	octave 2
	note A_, 8
	rest 1
	note B_, 6
	volume_envelope 4, 1
	pitch_slide 1, 2, C#
	sound_call .phrase1
	octave 2
	pitch_slide 1, 2, C#
	sound_call .phrase4
	octave 1
	pitch_slide 1, 1, E_
	sound_call .phrase5
	rest 4
	sound_call .phrase10
	octave 1
	pitch_slide 1, 1, E_
	sound_call .phrase5
	rest 4
	sound_call .phrase10
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 7
	pitch_slide 1, 1, E_
	sound_call .phrase7
	octave 3
	note A_, 3
	volume_envelope 4, 3
	note F_, 8
	rest 4
	volume_envelope 4, 1
	octave 1
	pitch_slide 1, 1, E_
	sound_call .phrase7
	octave 3
	note A_, 3
	note F_, 3
	sound_call .phrase2
	volume_envelope 4, 1
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	volume_envelope 4, 2
	sound_call .phrase2
	volume_envelope 4, 1
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	sound_call .phrase6
	sound_call .phrase8
	sound_call .phrase6
	sound_call .phrase8
	rest 4
	pitch_slide 1, 1, E_
	note G_, 2
	rest 10
	pitch_slide 1, 1, E_
	sound_call .phrase3
	rest 1
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	pitch_slide 1, 1, E_
	note G_, 2
	rest 1
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	sound_call .phrase9
	sound_call .phrase10
	octave 1
	pitch_slide 1, 1, E_
	sound_call .phrase3
	sound_call .phrase9
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 10
	sound_jump .loop

.phrase1:
	note E_, 2
	rest 1
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	rest 1
	pitch_slide 1, 2, C#
	note E_, 2
	rest 4
	pitch_slide 1, 2, C#
	note E_, 2
	rest 1
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 1
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	rest 1
	pitch_slide 1, 2, C#
	note E_, 2
	rest 1
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 1
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	rest 1
	pitch_slide 1, 2, C#
	note E_, 2
	rest 4
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	rest 1
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	rest 4
	pitch_slide 1, 2, C#
	note E_, 2
	rest 1
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 1
	sound_ret

.phrase2:
	octave 4
	note C_, 6
	octave 3
	note E_, 3
	note A_, 6
	octave 4
	note C_, 6
	octave 3
	note E_, 3
	octave 4
	note C_, 3
	octave 3
	note A_, 3
	note F_, 3
	volume_envelope 4, 3
	note C_, 8
	rest 1
	volume_envelope 4, 1
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	volume_envelope 4, 2
	octave 4
	note C_, 6
	octave 3
	note E_, 3
	note A_, 6
	octave 4
	note C_, 6
	octave 3
	note E_, 3
	octave 4
	note C_, 3
	octave 3
	note A_, 3
	note F_, 3
	volume_envelope 4, 3
	note C_, 8
	rest 1
	sound_ret

.phrase3:
	note G_, 2
	rest 4
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	rest 4
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 1
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	rest 4
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 1
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	rest 4
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	rest 1
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	sound_ret

.phrase4:
	note E_, 2
	rest 1
	pitch_slide 1, 2, C#
	note E_, 2
	rest 1
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 1
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	rest 1
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 1
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	rest 1
	sound_ret

.phrase5:
	note G_, 2
	rest 4
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	rest 1
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 1
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	rest 4
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	sound_ret

.phrase6:
	rest 4
	pitch_slide 1, 1, E_
	note G_, 2
	rest 7
	pitch_slide 1, 1, E_
	note G_, 2
	rest 7
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	pitch_slide 1, 1, E_
	note G_, 2
	rest 10
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	pitch_slide 1, 1, E_
	note G_, 2
	rest 7
	pitch_slide 1, 1, E_
	note G_, 2
	sound_ret

.phrase7:
	note G_, 2
	rest 7
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	pitch_slide 1, 1, E_
	note G_, 2
	rest 10
	volume_envelope 4, 2
	octave 4
	note D#, 3
	note C_, 3
	sound_ret

.phrase8:
	rest 7
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	pitch_slide 1, 1, E_
	note G_, 2
	rest 10
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	pitch_slide 1, 1, E_
	note G_, 2
	sound_ret

.phrase9:
	rest 1
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	rest 4
	sound_ret

.phrase10:
	octave 1
	pitch_slide 1, 1, E_
	note G_, 2
	rest 4
	octave 2
	pitch_slide 1, 2, C#
	note E_, 2
	rest 4
	sound_ret

Music_SnapVolcano_Ch3:
.loop:
	note_type 4, 1, 13
	octave 2
	pitch_slide 1, 2, E_
	note G_, 3
	sound_call .phrase1
	sound_call .phrase12
	sound_call .phrase12
	sound_call .phrase1
	sound_call .phrase12
	octave 3
	pitch_slide 1, 3, C#
	note E_, 3
	octave 1
	sound_call .phrase6
	rest 16
	rest 5
	sound_call .phrase6
	rest 16
	rest 5
	sound_call .phrase2
	octave 2
	note C_, 6
	note C_, 6
	note D_, 6
	note D_, 6
	octave 1
	sound_call .phrase2
	octave 2
	note C_, 6
	note C_, 6
	note D_, 6
	note D_, 6
	sound_call .phrase3
	note E_, 3
	octave 1
	sound_call .phrase5
	rest 9
	octave 2
	note D_, 3
	note E_, 3
	note C_, 6
	sound_call .phrase3
	note C_, 3
	octave 1
	sound_call .phrase5
	rest 9
	octave 2
	note E_, 3
	note D_, 3
	note C_, 6
	octave 1
	note A_, 16
	sound_call .phrase7
	note F_, 6
	note A_, 16
	sound_call .phrase7
	note F_, 6
	sound_call .phrase8
	note B_, 6
	sound_call .phrase8
	sound_call .phrase9
	note G#, 6
	sound_call .phrase9
	note G#, 6
	note B_, 6
	sound_call .phrase10
	note G#, 6
	note G#, 6
	sound_call .phrase10
	octave 2
	note E_, 6
	sound_call .phrase4
	octave 1
	note B_, 9
	rest 3
	octave 2
	sound_call .phrase4
	octave 1
	note B_, 9
	rest 3
	octave 2
	note E_, 6
	octave 1
	sound_call .phrase11
	rest 16
	rest 5
	sound_call .phrase11
	rest 16
	rest 5
	sound_jump .loop

.phrase1:
	octave 3
	pitch_slide 1, 3, C#
	note E_, 3
	octave 2
	pitch_slide 1, 2, E_
	note G_, 3
	rest 3
	octave 3
	pitch_slide 1, 3, C#
	note E_, 3
	pitch_slide 1, 3, C#
	note E_, 3
	rest 3
	pitch_slide 1, 3, C#
	note E_, 3
	octave 2
	pitch_slide 1, 2, E_
	note G_, 3
	octave 3
	pitch_slide 1, 3, C#
	note E_, 3
	pitch_slide 1, 3, C#
	note E_, 3
	octave 2
	pitch_slide 1, 2, E_
	note G_, 3
	pitch_slide 1, 2, E_
	note G_, 3
	octave 3
	pitch_slide 1, 3, C#
	note E_, 3
	pitch_slide 1, 3, C#
	note E_, 3
	rest 3
	octave 2
	pitch_slide 1, 2, E_
	note G_, 3
	rest 3
	octave 3
	pitch_slide 1, 3, C#
	note E_, 3
	octave 2
	pitch_slide 1, 2, E_
	note G_, 3
	rest 3
	octave 3
	pitch_slide 1, 3, C#
	note E_, 3
	rest 3
	pitch_slide 1, 3, C#
	note E_, 3
	octave 2
	pitch_slide 1, 2, E_
	note G_, 3
	octave 3
	pitch_slide 1, 3, C#
	note E_, 3
	pitch_slide 1, 3, C#
	note E_, 3
	octave 2
	pitch_slide 1, 2, E_
	note G_, 3
	pitch_slide 1, 2, E_
	note G_, 3
	sound_ret

.phrase2:
	note A_, 6
	octave 2
	note E_, 3
	note A_, 6
	note E_, 6
	octave 1
	note A_, 9
	rest 16
	rest 2
	note A_, 6
	octave 2
	note E_, 3
	note A_, 6
	note E_, 6
	octave 1
	note A_, 3
	sound_ret

.phrase3:
	octave 1
	note A_, 9
	octave 2
	note C_, 9
	octave 1
	note A_, 9
	rest 16
	rest 5
	note A_, 9
	octave 2
	note C_, 9
	octave 1
	note A_, 9
	rest 15
	octave 2
	note D_, 3
	sound_ret

.phrase4:
	note E_, 6
	octave 1
	note A_, 12
	rest 6
	octave 2
	note C_, 9
	rest 3
	octave 1
	note G#, 9
	rest 3
	note B_, 6
	note A_, 12
	rest 6
	octave 2
	note C_, 9
	rest 3
	sound_ret

.phrase5:
	note A_, 9
	octave 2
	note C_, 9
	octave 1
	note A_, 9
	rest 16
	rest 5
	note A_, 9
	octave 2
	note C_, 9
	octave 1
	note A_, 9
	sound_ret

.phrase6:
	note A_, 9
	octave 2
	note E_, 9
	octave 1
	note A_, 9
	rest 16
	rest 16
	rest 16
	sound_ret

.phrase7:
	note A_, 1
	rest 1
	octave 2
	note C_, 16
	note C_, 1
	rest 1
	octave 1
	note G#, 6
	sound_ret

.phrase8:
	note A_, 12
	rest 6
	octave 2
	note C_, 9
	rest 3
	octave 1
	note G#, 9
	rest 3
	sound_ret

.phrase9:
	note B_, 6
	note A_, 9
	note A_, 9
	octave 2
	note C_, 9
	rest 3
	octave 1
	note B_, 6
	sound_ret

.phrase10:
	note A_, 6
	note A_, 6
	octave 2
	note C_, 6
	note C_, 6
	octave 1
	note B_, 6
	note B_, 6
	sound_ret

.phrase11:
	note A_, 10
	rest 8
	note A_, 9
	rest 16
	rest 5
	note A_, 10
	rest 8
	note A_, 9
	sound_ret

.phrase12:
	octave 3
	pitch_slide 1, 3, C#
	note E_, 3
	octave 2
	pitch_slide 1, 2, E_
	note G_, 3
	sound_ret

Music_SnapVolcano_Ch4:
	toggle_noise 7
	drum_speed 4
.loop:
.repeat1:
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	sound_loop 2, .repeat1
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 14
	drum_note 4, 16
	rest 16
	rest 16
	drum_note 4, 12
	drum_note 4, 16
	sound_call .phrase1
	rest 16
	rest 4
	drum_note 4, 12
	drum_note 4, 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	sound_call .phrase1
	rest 16
	rest 16
	rest 16
	rest 16
	rest 12
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 4, 10
	sound_call .phrase2
	drum_note 4, 9
	drum_note 4, 3
	drum_note 4, 12
	drum_note 4, 9
	sound_call .phrase2
	drum_note 4, 9
	drum_note 4, 3
	drum_note 4, 12
	drum_note 4, 3
	drum_note 8, 6
	drum_note 8, 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 10
	drum_note 8, 6
	drum_note 8, 16
	rest 16
	rest 16
	rest 16
	rest 16
	drum_note 4, 2
	drum_note 4, 4
	drum_note 4, 4
	drum_note 8, 6
	drum_note 8, 16
	rest 14
	drum_note 4, 12
	drum_note 4, 9
	drum_note 4, 9
	drum_note 4, 16
	rest 14
	drum_note 8, 6
	drum_note 8, 16
	rest 14
	drum_note 4, 12
	drum_note 4, 9
	drum_note 4, 9
	drum_note 4, 6
	drum_note 4, 16
	rest 8
	sound_jump .loop

.phrase1:
	rest 16
	rest 16
	rest 16
	rest 16
	rest 4
	drum_note 4, 12
	drum_note 4, 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	sound_ret

.phrase2:
	drum_note 4, 6
	drum_note 4, 9
	drum_note 4, 9
	drum_note 4, 3
	drum_note 4, 12
	drum_note 4, 9
	drum_note 4, 6
	drum_note 4, 9
	sound_ret
