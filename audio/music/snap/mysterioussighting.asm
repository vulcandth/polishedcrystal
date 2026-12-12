; Pokémon Snap — Mysterious Sighting
; Music by Ikuko Mimori

Music_SnapMysteriousSighting:
	channel_count 4
	channel 1, Music_SnapMysteriousSighting_Ch1
	channel 2, Music_SnapMysteriousSighting_Ch2
	channel 3, Music_SnapMysteriousSighting_Ch3
	channel 4, Music_SnapMysteriousSighting_Ch4

Music_SnapMysteriousSighting_Ch1:
	tempo 159
	volume 7, 7
	duty_cycle 2
	octave 2
	note_type 12, 4, 5
	pitch_slide 1, 1, A#
	note C_, 12
	note_type 6, 4, 5
	rest 16
	rest 16
	rest 8
	note_type 12, 4, 5
	pitch_slide 1, 1, A#
	note C_, 12
	note_type 6, 4, 5
	rest 16
	rest 16
	rest 8
	pitch_slide 1, 1, A#
	note C_, 8
	volume_envelope 3, 4
	octave 4
	note C_, 8
	volume_envelope 3, 2
	octave 3
	note B_, 4
	sound_call .phrase2
	note C_, 8
	volume_envelope 4, 5
	octave 2
	pitch_slide 1, 1, A#
	note C_, 4
	volume_envelope 7, 4
	octave 3
	note C_, 4
	note D_, 4
	note E_, 4
	note F_, 4
	note G_, 4
	note E_, 7
	rest 1
	volume_envelope 7, 7
	note C_, 10
	rest 2
	volume_envelope 7, 4
	note G_, 4
	volume_envelope 7, 7
	octave 4
	note C_, 11
	rest 1
	volume_envelope 7, 4
	octave 3
	note B_, 7
	rest 1
	octave 4
	note C_, 4
	octave 3
	note G_, 7
	rest 1
	note F_, 7
	rest 1
	note E_, 6
	rest 2
	volume_envelope 7, 7
	note C_, 16
	note C_, 15
	rest 1
	volume_envelope 3, 4
	octave 4
	note C_, 8
	volume_envelope 3, 2
	octave 3
	note B_, 4
	volume_envelope 3, 4
	octave 4
	note C_, 8
	rest 4
	note C_, 8
	volume_envelope 6, 6
	octave 3
	note F_, 4
	note F_, 4
	volume_envelope 5, 6
	note F_, 5
	rest 3
	volume_envelope 3, 2
	note B_, 4
	sound_call .phrase2
	note C_, 8
	volume_envelope 6, 6
	octave 3
	note E_, 4
	volume_envelope 5, 6
	note E_, 4
	note E_, 5
	rest 3
	volume_envelope 3, 2
	note B_, 4
	volume_envelope 3, 4
	octave 4
	note C_, 8
	rest 12
	volume_envelope 6, 2
	octave 2
	sound_call .phrase3
	octave 2
	sound_call .phrase3
	octave 2
	sound_call .phrase3
	rest 6
	tempo 133
	sound_call .phrase4
	rest 16
	rest 16
	rest 16
	rest 16
	rest 8
	volume_envelope 6, 6
	octave 3
	note G_, 15
	volume_envelope 6, 2
	octave 2
	note G_, 1
	note G#, 1
	note A_, 1
	note A#, 1
	note B_, 1
	octave 3
	note C_, 1
	note C#, 1
	note D_, 1
	note D#, 1
	note E_, 1
	note F_, 1
	note D_, 1
	note D#, 1
	note E_, 1
	note F_, 1
	note F#, 1
	note G_, 1
	note E_, 1
	note F_, 1
	note F#, 1
	note G#, 1
	note A_, 1
	note G_, 1
	note A_, 1
	note A#, 1
	volume_envelope 6, 4
	octave 4
	note C_, 8
	sound_call .phrase4
	rest 16
	rest 16
	rest 8
	tempo 159
	octave 2
	note_type 12, 4, 5
	pitch_slide 1, 1, A#
	note C_, 12
	note_type 6, 4, 5
	rest 16
	volume_envelope 3, 4
	octave 4
	note C_, 8
	volume_envelope 3, 2
	sound_call .phrase1
	sound_call .phrase2
	note C_, 8
	volume_envelope 6, 6
	note C_, 4
	note C_, 4
	volume_envelope 5, 6
	note C_, 5
	rest 3
	volume_envelope 3, 2
	sound_call .phrase1
	sound_call .phrase2
	note C_, 8
	rest 8
	sound_ret

.phrase1:
	octave 3
	note B_, 4
	volume_envelope 3, 4
	octave 4
	note C_, 8
	rest 4
	note C_, 8
	volume_envelope 3, 2
	octave 3
	note B_, 4
	volume_envelope 3, 4
	octave 4
	note C_, 8
	rest 4
	note C_, 8
	volume_envelope 6, 6
	note C_, 4
	note C_, 4
	volume_envelope 5, 6
	note C_, 5
	rest 3
	volume_envelope 3, 2
	octave 3
	note B_, 4
	sound_ret

.phrase2:
	volume_envelope 3, 4
	octave 4
	note C_, 8
	rest 4
	note C_, 8
	volume_envelope 3, 2
	octave 3
	note B_, 4
	volume_envelope 3, 4
	octave 4
	note C_, 8
	rest 4
	sound_ret

.phrase3:
	note B_, 1
	octave 3
	note C_, 1
	note E_, 1
	note G_, 1
	note B_, 1
	octave 4
	note C_, 1
	sound_ret

.phrase4:
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	sound_ret

Music_SnapMysteriousSighting_Ch2:
	duty_cycle 2
	note_type 6, 4, 1
	octave 1
	pitch_slide 1, 1, D#
	sound_call .phrase3
	rest 6
	pitch_slide 1, 1, D#
	sound_call .phrase3
	rest 6
	volume_envelope 3, 4
	octave 3
	note G_, 8
	rest 4
	note C_, 8
	rest 4
	sound_call .phrase2
	sound_call .phrase5
	note G_, 8
	rest 4
	sound_call .phrase5
	sound_call .phrase1
	note G_, 8
	sound_call .phrase4
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	volume_envelope 3, 1
	octave 1
	pitch_slide 1, 1, D#
	note G_, 2
	rest 2
	pitch_slide 1, 1, D#
	note G_, 2
	rest 2
	volume_envelope 4, 0
	octave 3
	note C_, 16
	note_type 12, 4, 0
	note C_, 16
	note_type 6, 4, 0
	sound_call .phrase4
	rest 16
	rest 16
	rest 8
	rest 16
	rest 16
	volume_envelope 3, 4
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase5
	note G_, 8
	volume_envelope 4, 1
	octave 1
	pitch_slide 1, 1, D#
	note G_, 2
	rest 2
	volume_envelope 3, 4
	octave 3
	note C_, 8
	rest 4
	sound_ret

.phrase1:
	note G_, 8
	rest 4
	note C_, 8
	rest 4
	note G_, 8
	rest 4
	note C_, 8
	rest 4
	note G_, 8
	volume_envelope 4, 1
	octave 1
	pitch_slide 1, 1, D#
	note G_, 2
	rest 2
	volume_envelope 3, 2
	octave 3
	note C_, 4
	volume_envelope 3, 4
	note G_, 8
	rest 4
	note C_, 8
	rest 4
	note G_, 8
	rest 4
	note C_, 8
	rest 4
	note G_, 8
	volume_envelope 4, 1
	octave 1
	pitch_slide 1, 1, D#
	note G_, 2
	rest 2
	volume_envelope 3, 2
	octave 3
	note C_, 4
	volume_envelope 3, 4
	note G_, 8
	rest 4
	note C_, 8
	rest 4
	sound_ret

.phrase2:
	note G_, 8
	rest 4
	note C_, 8
	rest 4
	note G_, 8
	volume_envelope 4, 1
	octave 1
	pitch_slide 1, 1, D#
	note G_, 2
	rest 2
	volume_envelope 3, 2
	octave 3
	note C_, 4
	volume_envelope 3, 4
	note G_, 8
	rest 4
	sound_ret

.phrase3:
	note G_, 2
	rest 10
	pitch_slide 1, 1, D#
	note G_, 2
	rest 16
	rest 16
	rest 2
	pitch_slide 1, 1, D#
	note G_, 2
	rest 6
	pitch_slide 1, 1, D#
	note G_, 2
	sound_ret

.phrase4:
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	sound_ret

.phrase5:
	note C_, 8
	rest 4
	note G_, 8
	rest 4
	note C_, 8
	rest 4
	sound_ret

Music_SnapMysteriousSighting_Ch3:
	note_type 6, 2, 13
	octave 2
	note C_, 12
	sound_call .phrase1
	rest 16
	sound_call .phrase1
	rest 16
	rest 16
	rest 4
.repeat1:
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
	rest 16
	sound_loop 2, .repeat1
	rest 16
	rest 16
	rest 16
	rest 16
	note C_, 12
	sound_call .phrase1
	rest 16
	rest 16
	rest 12
	sound_ret

.phrase1:
	rest 16
	rest 16
	rest 16
	rest 4
	note C_, 12
	rest 16
	rest 16
	rest 16
	rest 4
	note C_, 12
	rest 16
	rest 16
	rest 16
	rest 4
	note C_, 12
	rest 16
	sound_ret

Music_SnapMysteriousSighting_Ch4:
	toggle_noise 7
	drum_speed 6
	sound_call .phrase1
	drum_note 12, 8
	drum_note 12, 8
.repeat2:
	drum_note 12, 4
	drum_note 1, 12
	drum_note 1, 8
	drum_note 12, 4
	drum_note 1, 12
	drum_note 1, 8
	sound_loop 2, .repeat2
.repeat3:
	drum_note 12, 12
	drum_note 12, 16
	rest 16
	rest 4
	drum_note 12, 8
	drum_note 12, 8
	sound_loop 2, .repeat3
	drum_note 12, 12
	drum_note 12, 16
	rest 16
	drum_note 10, 16
	rest 4
	drum_note 4, 4
	drum_note 4, 4
	drum_note 4, 4
	drum_note 4, 4
	drum_note 4, 4
	drum_note 4, 4
	sound_call .phrase2
	drum_note 10, 4
	drum_note 4, 4
	drum_note 1, 4
	drum_note 1, 4
	sound_call .phrase2
	drum_note 4, 4
	drum_note 4, 4
	drum_note 10, 4
	drum_note 1, 4
	sound_call .phrase2
	drum_note 4, 4
	drum_note 4, 4
	drum_note 12, 4
	drum_note 1, 4
	drum_note 10, 4
.repeat1:
	drum_note 4, 4
	drum_note 12, 4
	drum_note 12, 4
	drum_note 4, 4
	drum_note 4, 4
	drum_note 12, 4
	drum_note 12, 4
	drum_note 4, 4
	sound_loop 2, .repeat1
	drum_note 4, 4
	drum_note 12, 4
	drum_note 9, 4
	drum_note 4, 4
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
	rest 4
	rest 16
	rest 16
	drum_note 1, 12
	drum_note 1, 16
	rest 16
	rest 4
	drum_note 12, 8
	drum_note 12, 8
	sound_call .phrase1
	drum_note 12, 8
	drum_note 12, 16
	sound_ret

.phrase1:
	drum_note 12, 12
	drum_note 12, 16
	rest 16
	rest 4
	drum_note 12, 8
	drum_note 12, 8
	drum_note 12, 12
	drum_note 12, 16
	rest 16
	rest 4
	drum_note 12, 8
	drum_note 12, 8
	drum_note 12, 12
	drum_note 12, 16
	rest 16
	rest 4
	sound_ret

.phrase2:
	drum_note 4, 4
	drum_note 4, 4
	drum_note 1, 4
	drum_note 1, 4
	drum_note 4, 4
	drum_note 4, 4
	drum_note 1, 4
	drum_note 1, 4
	sound_ret
