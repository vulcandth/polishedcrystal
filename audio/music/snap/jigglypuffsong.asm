; Pokémon Snap — Jigglypuff's Song
; Music by Ikuko Mimori

Music_SnapJigglypuffSong:
	channel_count 2
	channel 1, Music_SnapJigglypuffSong_Ch1
	channel 2, Music_SnapJigglypuffSong_Ch2

Music_SnapJigglypuffSong_Ch1:
	tempo 172
	volume 7, 7
	vibrato 8, 3, 4
.loop:
	duty_cycle 2
	note_type 8, 8, 7
	octave 3
	pitch_slide 1, 3, D_
	sound_call .phrase1
	note F#, 11
	rest 3
	note E_, 3
	note F#, 8
	rest 1
	volume_envelope 8, 0
	pitch_slide 1, 3, D_
	note D#, 12
	rest 12
	volume_envelope 8, 7
	pitch_slide 1, 3, D_
	sound_call .phrase1
	note_type 16, 8, 0
	note F#, 12
	note_type 8, 8, 0
	rest 16
	rest 10
	sound_jump .loop

.phrase1:
	note D#, 11
	rest 3
	note G_, 4
	note D_, 6
	note E_, 11
	rest 1
	pitch_slide 1, 3, G#
	note G_, 10
	sound_ret

Music_SnapJigglypuffSong_Ch2:
	vibrato 8, 3, 4
	pitch_offset 1
.loop:
	note_type 8, 8, 3
	rest 2
	duty_cycle 2
	volume_envelope 3, 4
	octave 3
	pitch_slide 1, 3, D_
	sound_call .phrase1
	note F#, 11
	rest 3
	note E_, 3
	note F#, 8
	rest 1
	pitch_slide 1, 3, D_
	note D#, 12
	rest 12
	pitch_slide 1, 3, D_
	sound_call .phrase1
	note_type 16, 3, 4
	note F#, 12
	note_type 8, 3, 4
	rest 16
	rest 8
	sound_jump .loop

.phrase1:
	note D#, 11
	rest 3
	note G_, 4
	note D_, 6
	note E_, 11
	rest 1
	pitch_slide 1, 3, G#
	note G_, 10
	sound_ret
