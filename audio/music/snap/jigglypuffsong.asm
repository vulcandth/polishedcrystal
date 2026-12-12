; Pokémon Snap — Jigglypuff's Song
; Music by Ikuko Mimori

Music_SnapJigglypuffSong:
	channel_count 1
	channel 3, Music_SnapJigglypuffSong_Ch3

Music_SnapJigglypuffSong_Ch3:
	tempo 172
	volume 7, 7
	vibrato 8, 2, 4
.loop:
	note_type 8, 1, 14
	octave 4
	pitch_slide 1, 4, D_
	sound_call .phrase1
	note F#, 11
	volume_envelope 2, 14
	note F#, 2
	volume_envelope 3, 14
	note F#, 1
	volume_envelope 1, 14
	note E_, 3
	note F#, 8
	rest 1
	pitch_slide 1, 4, D_
	note D#, 12
	volume_envelope 2, 14
	note D_, 2
	volume_envelope 3, 14
	note D_, 4
	rest 6
	volume_envelope 1, 14
	pitch_slide 1, 4, D_
	sound_call .phrase1
	note_type 16, 1, 14
	note F#, 12
	note_type 8, 2, 14
	note F#, 2
	volume_envelope 3, 14
	note F#, 4
	rest 16
	rest 4
	sound_jump .loop

.phrase1:
	note D#, 11
	volume_envelope 2, 14
	note D_, 2
	volume_envelope 3, 14
	note D_, 1
	volume_envelope 1, 14
	note G_, 4
	note D_, 6
	note E_, 11
	rest 1
	pitch_slide 1, 4, G#
	note G_, 10
	sound_ret
