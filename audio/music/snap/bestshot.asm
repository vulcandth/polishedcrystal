; Pokémon Snap — Best Shot
; Music by Ikuko Mimori

Music_SnapBestShot:
	channel_count 4
	channel 1, Music_SnapBestShot_Ch1
	channel 2, Music_SnapBestShot_Ch2
	channel 3, Music_SnapBestShot_Ch3
	channel 4, Music_SnapBestShot_Ch4

Music_SnapBestShot_Ch1:
	tempo 101
	volume 7, 7
	vibrato 14, 1, 4
	duty_cycle 2
	note_type 8, 7, 4
	octave 4
	note G_, 2
	note F_, 2
	note E_, 2
	note F_, 2
	note E_, 2
	note D_, 2
	octave 3
	note B_, 2
	octave 4
	note C_, 2
	note D_, 2
	note E_, 2
	note F_, 2
	note G_, 2
	note E_, 4
	rest 5
	note E_, 3
	note E_, 4
	rest 8
.loop:
	note_type 8, 8, 3
	rest 3
	duty_cycle 2
	volume_envelope 6, 4
	octave 4
	note E_, 6
	volume_envelope 6, 2
	note E_, 3
	volume_envelope 6, 4
	note D_, 6
	note C_, 6
	volume_envelope 6, 2
	note D_, 3
	volume_envelope 6, 4
	note E_, 6
	note C_, 6
	volume_envelope 7, 4
	octave 3
	note G_, 3
	note A_, 3
	note B_, 3
	volume_envelope 6, 4
	octave 4
	note F_, 6
	rest 3
	note C_, 6
	octave 3
	note F_, 4
	rest 2
	volume_envelope 7, 4
	note A_, 4
	rest 2
	volume_envelope 6, 2
	note A_, 3
	note B_, 3
	volume_envelope 6, 4
	octave 4
	note C_, 6
	volume_envelope 6, 2
	octave 3
	note B_, 3
	octave 4
	note C_, 3
	note D_, 3
	volume_envelope 6, 4
	octave 3
	note B_, 6
	rest 3
	note G_, 6
	note B_, 4
	rest 2
	volume_envelope 7, 4
	note B_, 4
	rest 2
	volume_envelope 6, 4
	octave 4
	note F_, 6
	volume_envelope 6, 2
	note F_, 3
	volume_envelope 6, 3
	note E_, 5
	rest 1
	volume_envelope 6, 4
	note D_, 6
	volume_envelope 6, 3
	note E_, 5
	rest 1
	volume_envelope 7, 4
	note C_, 3
	note C_, 3
	volume_envelope 6, 2
	note D_, 3
	volume_envelope 7, 4
	note C_, 3
	note C_, 4
	rest 2
	volume_envelope 6, 3
	note C_, 5
	rest 16
	rest 3
	sound_jump .loop

Music_SnapBestShot_Ch2:
	duty_cycle 2
	note_type 8, 5, 4
	octave 4
	note E_, 2
	note D_, 2
	note C_, 2
	note D_, 2
	note C_, 2
	octave 3
	note B_, 2
	note G_, 2
	note A_, 2
	note B_, 2
	octave 4
	note C_, 2
	note D_, 2
	note E_, 2
	note C_, 4
	rest 5
	octave 3
	note G_, 3
	octave 4
	note C_, 4
	rest 8
.loop:
	note_type 8, 8, 3
	rest 3
	duty_cycle 2
	volume_envelope 4, 4
	octave 3
	note G_, 6
	volume_envelope 4, 2
	note G_, 3
	volume_envelope 4, 4
	note F_, 6
	note E_, 6
	volume_envelope 4, 2
	note F_, 3
	volume_envelope 4, 4
	note G_, 6
	note E_, 6
	volume_envelope 5, 4
	note E_, 3
	note F_, 3
	note G_, 3
	volume_envelope 4, 4
	note A_, 6
	rest 3
	note F_, 6
	note C_, 4
	rest 2
	volume_envelope 5, 4
	note F_, 4
	rest 2
	volume_envelope 4, 2
	note F_, 3
	note G_, 3
	volume_envelope 4, 4
	note A_, 6
	volume_envelope 4, 2
	note G_, 3
	note A_, 3
	note B_, 3
	volume_envelope 4, 4
	note G_, 6
	rest 3
	note D_, 6
	note G_, 4
	rest 2
	volume_envelope 5, 4
	note G_, 4
	rest 2
	volume_envelope 4, 4
	note A_, 6
	volume_envelope 4, 2
	note A_, 3
	volume_envelope 4, 3
	note G_, 5
	rest 1
	note F_, 5
	rest 1
	note G_, 5
	rest 1
	volume_envelope 5, 4
	note G_, 3
	note G_, 3
	volume_envelope 4, 2
	note F_, 3
	volume_envelope 5, 4
	note G_, 3
	note G_, 4
	rest 2
	volume_envelope 4, 3
	note E_, 5
	rest 16
	rest 3
	sound_jump .loop

Music_SnapBestShot_Ch3:
	note_type 8, 1, 0
	rest 16
	rest 16
	rest 16
.loop:
	note_type 8, 1, 13
	octave 2
	note C_, 7
	rest 2
	note G_, 7
	rest 2
	note E_, 5
	rest 1
	note C_, 7
	rest 2
	note D_, 7
	rest 2
	note E_, 5
	rest 1
	note F_, 7
	rest 2
	note C_, 7
	rest 2
	octave 1
	note A_, 5
	rest 1
	note F_, 7
	rest 2
	note A_, 7
	rest 2
	octave 2
	note C_, 5
	rest 1
	octave 1
	note G_, 7
	rest 2
	octave 2
	note D_, 7
	rest 2
	octave 1
	note B_, 5
	rest 1
	note G_, 7
	rest 2
	note A_, 7
	rest 2
	note B_, 5
	rest 1
	octave 2
	note C_, 10
	rest 2
	octave 1
	note G_, 10
	rest 2
	octave 2
	note C_, 5
	rest 13
	octave 1
	note G_, 5
	rest 1
	sound_jump .loop

Music_SnapBestShot_Ch4:
	toggle_noise 7
	drum_speed 8
	drum_note 8, 3
	drum_note 8, 6
	drum_note 4, 6
	drum_note 8, 6
	drum_note 8, 3
	drum_note 4, 9
	drum_note 8, 3
	drum_note 8, 6
	drum_note 4, 2
	drum_note 4, 1
	drum_note 4, 2
	drum_note 4, 1
.loop:
.repeat1:
	drum_note 12, 3
	drum_note 4, 3
	drum_note 8, 3
	drum_note 12, 3
	drum_note 8, 3
	drum_note 8, 3
	drum_note 4, 3
	drum_note 8, 3
	drum_note 8, 3
	drum_note 4, 3
	drum_note 4, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 4, 3
	drum_note 12, 3
	drum_note 4, 3
	sound_loop 2, .repeat1
	drum_note 12, 3
	drum_note 8, 3
	drum_note 8, 3
	drum_note 12, 3
	drum_note 8, 3
	drum_note 4, 3
	drum_note 8, 3
	drum_note 8, 3
	drum_note 8, 3
	drum_note 8, 3
	drum_note 4, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 4, 3
	drum_note 12, 3
	drum_note 4, 3
	drum_note 4, 2
	drum_note 4, 1
	drum_note 4, 1
	drum_note 4, 2
	drum_note 4, 3
	drum_note 4, 3
	drum_note 8, 2
	drum_note 8, 1
	drum_note 8, 1
	drum_note 8, 2
	drum_note 8, 1
	drum_note 8, 1
	drum_note 8, 1
	drum_note 8, 1
	drum_note 8, 1
	drum_note 8, 1
	drum_note 12, 3
	drum_note 4, 6
	drum_note 4, 3
	drum_note 4, 6
	drum_note 8, 3
	drum_note 8, 3
	sound_jump .loop
