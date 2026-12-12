; Pokémon Snap — Photo Album
; Music by Ikuko Mimori

Music_SnapPhotoAlbum:
	channel_count 4
	channel 1, Music_SnapPhotoAlbum_Ch1
	channel 2, Music_SnapPhotoAlbum_Ch2
	channel 3, Music_SnapPhotoAlbum_Ch3
	channel 4, Music_SnapPhotoAlbum_Ch4

Music_SnapPhotoAlbum_Ch1:
	tempo 199
	volume 7, 7
	vibrato 14, 1, 4
	duty_cycle 2
	note_type 12, 6, 4
	octave 4
	note D#, 4
	volume_envelope 6, 2
	note C#, 2
	note C_, 2
	volume_envelope 6, 4
	octave 3
	note A#, 8
	octave 4
	note C#, 4
	volume_envelope 6, 2
	note C_, 2
	octave 3
	note A#, 2
	volume_envelope 6, 4
	note G#, 8
	volume_envelope 6, 2
	note G#, 2
	note A#, 2
	volume_envelope 6, 4
	octave 4
	note C_, 4
	octave 3
	note G#, 4
	octave 4
	note G#, 4
	note G_, 4
	note F_, 4
	note D#, 8
	volume_envelope 7, 7
	octave 3
	note G#, 8
	note A#, 8
	octave 4
	note C_, 8
	note C#, 8
	note D#, 8
	note C_, 8
	octave 3
	note A#, 8
	volume_envelope 6, 7
	note G#, 8
.loop:
	duty_cycle 2
	note_type 12, 7, 7
	octave 4
	note C_, 8
	octave 3
	note A#, 8
	note A#, 8
	note G#, 8
	note G#, 8
	octave 4
	note C_, 8
	octave 3
	note A#, 8
	note G_, 4
	volume_envelope 7, 4
	note G#, 2
	note A#, 2
	volume_envelope 7, 7
	octave 4
	note C_, 10
	volume_envelope 7, 4
	octave 3
	note A#, 2
	note G#, 2
	note G_, 2
	volume_envelope 7, 7
	note A#, 10
	volume_envelope 7, 4
	note G#, 2
	note A#, 2
	octave 4
	note C_, 2
	volume_envelope 7, 7
	note D#, 4
	note C#, 4
	note C_, 4
	octave 3
	note G#, 4
	note A#, 8
	note G#, 8
	sound_jump .loop

Music_SnapPhotoAlbum_Ch2:
	duty_cycle 2
	note_type 12, 4, 4
	octave 3
	note G#, 8
	note G_, 8
	note F#, 8
	note F_, 8
	note E_, 8
	note D#, 8
	note A#, 4
	note G#, 4
	note G_, 8
	note G#, 8
	note G_, 8
	note F#, 8
	note F_, 8
	note E_, 8
	note D#, 8
	note G_, 4
	note D#, 4
	note G#, 8
.loop:
	duty_cycle 2
	note_type 12, 4, 2
	sound_call .phrase1
	note D#, 2
	octave 4
	note D#, 2
	octave 3
	note G_, 2
	note A#, 2
	note F#, 2
	note G#, 2
	note A#, 2
	octave 4
	note C#, 2
	note C_, 2
	octave 3
	note A#, 2
	note G#, 2
	note G#, 2
	note E_, 2
	note G#, 2
	octave 4
	note C_, 2
	sound_call .phrase1
.repeat1:
	note G_, 2
	note G#, 2
	note A#, 2
	octave 4
	note C_, 2
	octave 3
	note G#, 2
	note A#, 2
	sound_loop 2, .repeat1
	note G#, 2
	note G_, 2
	note G#, 2
	note A#, 2
	octave 4
	note C_, 2
	note C#, 2
	note D#, 2
	octave 3
	note A#, 2
	note G#, 2
.repeat2:
	note G_, 2
	note G#, 2
	octave 4
	note C_, 2
	octave 3
	note G#, 2
	sound_loop 2, .repeat2
	note F_, 2
	note G#, 2
	note A#, 2
	note G#, 2
	note G_, 2
	note A#, 2
	note G#, 2
	note D#, 2
	note G#, 2
	octave 4
	note C_, 2
	sound_jump .loop

.phrase1:
	octave 3
	note G#, 2
	note D#, 2
	note G#, 2
	octave 4
	note C_, 2
	octave 3
	note A#, 2
	sound_ret

Music_SnapPhotoAlbum_Ch3:
	note_type 12, 1, 0
	rest 16
	rest 16
	rest 16
	rest 16
	volume_envelope 1, 13
	octave 2
	note G#, 8
	note A#, 8
	note G#, 8
	note F_, 8
	note E_, 8
	note G#, 8
	note G_, 8
	note G#, 8
.loop:
	note_type 12, 1, 13
	octave 2
	note G#, 8
	note G_, 8
	note F#, 8
	note F_, 8
	note E_, 8
	note D#, 8
	note D_, 8
	note D#, 8
	note G#, 8
	note G_, 8
	note F#, 8
	note F_, 8
	note E_, 8
	note D#, 8
	note G_, 8
	note G#, 8
	sound_jump .loop

Music_SnapPhotoAlbum_Ch4:
	toggle_noise 7
	drum_speed 12
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
.loop:
.repeat1:
	drum_note 1, 8
	drum_note 1, 8
	drum_note 1, 8
	drum_note 1, 8
	drum_note 1, 8
	drum_note 1, 8
	drum_note 1, 8
	drum_note 1, 8
	sound_loop 2, .repeat1
	sound_jump .loop
