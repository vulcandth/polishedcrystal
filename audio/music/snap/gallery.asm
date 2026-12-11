; Pokémon Snap — Gallery
; Music by Ikuko Mimori

Music_SnapGallery:
	channel_count 4
	channel 1, Music_SnapGallery_Ch1
	channel 2, Music_SnapGallery_Ch2
	channel 3, Music_SnapGallery_Ch3
	channel 4, Music_SnapGallery_Ch4

Music_SnapGallery_Ch1:
	tempo 145
	volume 7, 7
	vibrato 10, 2, 4
	duty_cycle 1
	note_type 8, 10, 2
	octave 4
	note D_, 2
	rest 1
	note D_, 2
	rest 1
	note D_, 2
	rest 7
	volume_envelope 10, 4
	note C_, 4
	rest 2
	volume_envelope 10, 2
	note C#, 2
	rest 1
	note D_, 2
	rest 16
	rest 6
.loop:
	duty_cycle 1
	note_type 8, 10, 3
	octave 4
	sound_call .phrase1
	volume_envelope 10, 3
	note E_, 3
	volume_envelope 10, 4
	note F#, 6
	volume_envelope 10, 3
	note F#, 5
	rest 1
	volume_envelope 8, 3
	note D_, 3
	volume_envelope 10, 3
	note E_, 5
	rest 1
	volume_envelope 10, 4
	note D_, 6
	note F#, 6
	note D_, 6
	note E_, 6
	volume_envelope 10, 3
	note D_, 3
	note E_, 3
	note F#, 3
	sound_call .phrase1
	volume_envelope 10, 3
	note E_, 3
	note F#, 5
	rest 1
	note G_, 3
	rest 16
	rest 16
	rest 13
	note G_, 3
	volume_envelope 10, 2
	octave 3
	note D_, 3
	note E_, 3
	note F#, 3
	note G_, 2
	rest 1
	volume_envelope 10, 3
	octave 4
	note E_, 3
	volume_envelope 10, 2
	octave 3
	note F#, 2
	rest 1
	note E_, 2
	rest 1
	note F#, 3
	note A_, 2
	rest 4
	volume_envelope 10, 4
	note F#, 5
	rest 1
	volume_envelope 10, 2
	note G_, 3
	note F#, 3
	note D_, 2
	rest 1
	volume_envelope 10, 4
	note A_, 7
	rest 2
	note G_, 8
	rest 4
	note F#, 6
	volume_envelope 10, 2
	note G_, 2
	rest 1
	note F#, 1
	note G_, 1
	note F#, 1
	note D_, 2
	rest 1
	note A_, 2
	rest 1
	note G_, 2
	rest 1
	volume_envelope 10, 4
	note F#, 4
	rest 2
	volume_envelope 10, 2
	octave 4
	note D_, 2
	rest 4
	volume_envelope 8, 3
	note E_, 3
	volume_envelope 10, 3
	note F#, 5
	rest 1
	volume_envelope 10, 2
	note D_, 2
	rest 4
	volume_envelope 10, 4
	note G_, 6
	volume_envelope 11, 2
	note D_, 2
	rest 4
	volume_envelope 10, 4
	note F#, 6
	volume_envelope 10, 2
	octave 3
	note A_, 3
	note B_, 3
	octave 4
	note C_, 2
	rest 1
	octave 3
	note B_, 3
	rest 1
	note G_, 3
	rest 2
	note E_, 2
	rest 1
	volume_envelope 10, 4
	note D_, 8
	volume_envelope 10, 2
	note C#, 1
	volume_envelope 8, 2
	note C_, 1
	octave 2
	note B_, 1
	note A_, 1
	rest 16
	rest 8
	volume_envelope 10, 2
	octave 3
	note G_, 1
	rest 2
	note G_, 1
	rest 2
	note G_, 2
	rest 1
	volume_envelope 10, 3
	octave 4
	note F#, 5
	rest 1
	volume_envelope 10, 2
	octave 3
	note F#, 1
	rest 5
	note G_, 2
	rest 4
	volume_envelope 10, 4
	octave 4
	note E_, 6
	volume_envelope 10, 2
	octave 3
	note E_, 2
	rest 1
	note F#, 2
	rest 1
	volume_envelope 10, 3
	octave 4
	note E_, 3
	volume_envelope 10, 4
	octave 3
	note G_, 4
	rest 2
	volume_envelope 10, 2
	note F#, 1
	rest 2
	note F#, 1
	rest 2
	note F#, 2
	rest 1
	volume_envelope 10, 3
	octave 4
	note E_, 3
	volume_envelope 10, 2
	octave 3
	note E_, 2
	rest 1
	volume_envelope 10, 3
	octave 4
	note D_, 1
	volume_envelope 10, 2
	octave 3
	note E_, 2
	rest 3
	note F#, 3
	rest 3
	volume_envelope 10, 4
	octave 4
	note D_, 6
	volume_envelope 10, 2
	octave 3
	note F#, 2
	rest 1
	volume_envelope 10, 4
	note D_, 4
	note E_, 4
	rest 1
	volume_envelope 10, 2
	note F#, 3
	volume_envelope 10, 3
	octave 4
	note G_, 3
	volume_envelope 10, 2
	octave 3
	note G_, 2
	rest 1
	volume_envelope 8, 3
	octave 4
	note E_, 3
	volume_envelope 10, 2
	note D_, 2
	rest 1
	sound_call .phrase2
	volume_envelope 10, 3
	octave 4
	note G_, 3
	volume_envelope 10, 2
	sound_call .phrase2
	note A_, 2
	rest 4
	note F#, 2
	rest 1
	note G_, 2
	rest 1
	note A_, 2
	rest 1
	note G_, 2
	rest 16
	rest 16
	rest 14
	sound_jump .loop

.phrase1:
	note G_, 5
	rest 1
	volume_envelope 8, 3
	note E_, 3
	volume_envelope 10, 3
	note F#, 5
	rest 1
	volume_envelope 10, 4
	note E_, 6
	note G_, 6
	note E_, 6
	note F#, 6
	sound_ret

.phrase2:
	note C_, 2
	rest 1
	volume_envelope 10, 3
	note E_, 3
	volume_envelope 10, 2
	octave 3
	note B_, 2
	rest 1
	sound_ret

Music_SnapGallery_Ch2:
	vibrato 10, 2, 4
	duty_cycle 0
	note_type 8, 7, 2
	octave 3
	note B_, 2
	rest 1
	note B_, 2
	rest 1
	note B_, 2
	rest 7
	volume_envelope 7, 4
	note A_, 4
	rest 2
	volume_envelope 7, 2
	note G_, 2
	rest 1
	note F#, 2
	rest 16
	rest 6
.loop:
	duty_cycle 1
	note_type 8, 7, 3
	octave 3
	sound_call .phrase1
	rest 13
	sound_call .phrase1
	rest 13
	duty_cycle 0
	volume_envelope 7, 2
	note E_, 1
	rest 2
	note E_, 1
	rest 2
	note E_, 2
	rest 1
	duty_cycle 1
	volume_envelope 7, 4
	note F#, 6
	duty_cycle 0
	volume_envelope 7, 2
	note E_, 1
	rest 5
	note E_, 2
	rest 4
	duty_cycle 1
	volume_envelope 7, 3
	octave 4
	note C_, 5
	rest 1
	duty_cycle 0
	volume_envelope 7, 2
	octave 3
	note C_, 2
	rest 1
	note D_, 2
	rest 1
	duty_cycle 1
	volume_envelope 7, 3
	octave 4
	note C_, 3
	duty_cycle 0
	volume_envelope 7, 4
	octave 3
	note E_, 4
	rest 2
	volume_envelope 7, 2
	note D_, 1
	rest 2
	note D_, 1
	rest 2
	note D_, 2
	rest 1
	duty_cycle 1
	volume_envelope 7, 3
	note E_, 3
	duty_cycle 0
	volume_envelope 7, 2
	note C_, 2
	rest 1
	duty_cycle 1
	volume_envelope 7, 3
	note B_, 1
	duty_cycle 0
	volume_envelope 7, 2
	note C_, 2
	rest 3
	note D_, 3
	rest 3
	duty_cycle 1
	volume_envelope 7, 3
	note B_, 5
	rest 1
	volume_envelope 7, 4
	note E_, 6
	volume_envelope 7, 3
	note B_, 4
	rest 5
	note G_, 3
	volume_envelope 7, 4
	octave 4
	note C_, 6
	octave 3
	note F#, 6
	octave 4
	note C_, 6
	octave 3
	note G_, 6
	volume_envelope 7, 3
	octave 4
	note C_, 5
	rest 1
	volume_envelope 7, 4
	octave 3
	note F#, 6
	volume_envelope 7, 3
	octave 4
	note C_, 3
	octave 3
	note F#, 5
	rest 1
	note G_, 3
	rest 16
	rest 16
	rest 13
	sound_jump .loop

.phrase1:
	note G_, 3
	volume_envelope 7, 4
	octave 4
	note C_, 6
	octave 3
	note F#, 6
	octave 4
	note C_, 6
	octave 3
	note G_, 6
	volume_envelope 7, 3
	octave 4
	note C_, 5
	rest 1
	volume_envelope 7, 4
	octave 3
	note F#, 6
	volume_envelope 7, 3
	octave 4
	note C_, 3
	volume_envelope 7, 4
	octave 3
	note F#, 6
	volume_envelope 7, 3
	note F#, 3
	volume_envelope 7, 4
	note B_, 6
	note E_, 6
	note B_, 6
	note F#, 6
	volume_envelope 7, 3
	note B_, 5
	rest 1
	volume_envelope 7, 4
	note E_, 6
	volume_envelope 7, 3
	note B_, 4
	rest 5
	note G_, 3
	volume_envelope 7, 4
	octave 4
	note C_, 6
	octave 3
	note F#, 6
	octave 4
	note C_, 6
	octave 3
	note G_, 6
	volume_envelope 7, 3
	octave 4
	note C_, 5
	rest 1
	volume_envelope 7, 4
	octave 3
	note F#, 6
	volume_envelope 7, 3
	octave 4
	note C_, 3
	octave 3
	note F#, 5
	rest 1
	note G_, 3
	rest 16
	rest 16
	sound_ret

Music_SnapGallery_Ch3:
	note_type 8, 1, 3
	octave 2
	note D_, 2
	rest 1
	octave 1
	note A_, 2
	rest 1
	octave 2
	note D_, 2
	rest 7
	note C_, 4
	rest 2
	octave 1
	note A_, 2
	rest 1
	octave 2
	note D_, 2
	rest 4
	octave 1
	note A_, 8
	rest 10
.loop:
	note_type 8, 1, 3
	octave 1
	sound_call .phrase1
	rest 1
	octave 1
	pitch_slide 1, 1, A#
	note A_, 5
	rest 1
	sound_call .phrase1
	rest 1
	octave 1
	pitch_slide 1, 1, A#
	note A_, 5
	rest 1
	sound_call .phrase1
	rest 1
	octave 1
	pitch_slide 1, 1, A#
	note A_, 5
	rest 1
	sound_jump .loop

.phrase1:
	note A_, 8
	rest 1
	octave 2
	note E_, 2
	rest 1
	note E_, 8
	rest 1
	octave 1
	note A_, 4
	rest 2
	note A_, 5
	rest 1
	octave 2
	note E_, 2
	rest 1
	note E_, 6
	octave 1
	note A_, 5
	rest 1
	note G_, 8
	rest 1
	octave 2
	note D_, 2
	rest 1
	note D_, 8
	rest 1
	octave 1
	note G_, 4
	rest 2
	note G_, 5
	rest 1
	octave 2
	note D_, 2
	rest 1
	note D_, 6
	octave 1
	note G_, 3
	note G#, 2
	rest 1
	note A_, 8
	rest 1
	octave 2
	note E_, 2
	rest 1
	note E_, 8
	rest 1
	octave 1
	note A_, 4
	rest 2
	note A_, 5
	rest 1
	octave 2
	note E_, 2
	rest 1
	note E_, 6
	octave 1
	note A_, 5
	rest 1
	note G_, 3
	rest 16
	rest 16
	rest 4
	octave 2
	note G_, 2
	sound_ret

Music_SnapGallery_Ch4:
	toggle_noise 7
	drum_speed 8
	drum_note 11, 3
	drum_note 11, 3
	drum_note 11, 9
	drum_note 11, 6
	drum_note 11, 3
	drum_note 11, 6
	drum_note 6, 6
	drum_note 7, 2
	drum_note 7, 1
	drum_note 7, 1
	drum_note 3, 2
	drum_note 9, 6
.loop:
.repeat1:
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 4, 1
	drum_note 4, 2
	drum_note 4, 3
	drum_note 4, 3
	drum_note 6, 3
	drum_note 4, 3
	drum_note 4, 3
	drum_note 4, 6
	drum_note 7, 1
	drum_note 6, 4
	drum_note 6, 1
	drum_note 7, 3
	drum_note 9, 3
	drum_note 1, 3
	drum_note 2, 6
	sound_loop 3, .repeat1
	sound_jump .loop
