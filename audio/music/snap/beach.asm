; Pokémon Snap — Beach
; Music by Ikuko Mimori

Music_SnapBeach:
	channel_count 4
	channel 1, Music_SnapBeach_Ch1
	channel 2, Music_SnapBeach_Ch2
	channel 3, Music_SnapBeach_Ch3
	channel 4, Music_SnapBeach_Ch4

Music_SnapBeach_Ch1:
	tempo 199
	volume 7, 7
	vibrato 14, 1, 4
	note_type 8, 8, 3
	rest 3
	duty_cycle 2
	volume_envelope 4, 2
	octave 3
.repeat1:
	note E_, 4
	rest 2
	note E_, 4
	rest 2
	note E_, 4
	rest 2
	note E_, 4
	rest 2
	note E_, 4
	rest 2
	note E_, 4
	rest 2
	sound_loop 2, .repeat1
	note E_, 4
	rest 2
	note E_, 4
	rest 2
	note E_, 4
	rest 2
	note E_, 3
.loop:
	duty_cycle 2
	note_type 8, 7, 4
	octave 3
	note E_, 12
	rest 16
	rest 8
	note C_, 6
	note D_, 6
	note G_, 12
	note D_, 12
	rest 12
	note F_, 6
	note E_, 6
	note F_, 12
	note C_, 12
	octave 2
	note A_, 12
	octave 3
	note C_, 6
	note D_, 6
	octave 2
	note B_, 12
	note G_, 12
	octave 3
	note G_, 12
	note D_, 12
	rest 12
	volume_envelope 8, 6
	note C_, 6
	note D_, 6
	note E_, 9
	note D_, 3
	note E_, 14
	rest 16
	octave 2
	note B_, 6
	octave 3
	note G_, 12
	note D_, 9
	rest 9
	octave 2
	note A_, 6
	octave 3
	note C_, 6
	note D_, 6
	note E_, 12
	note C_, 12
	rest 6
	octave 2
	note G_, 6
	note B_, 6
	octave 3
	note C_, 6
	note D_, 12
	note E_, 12
	note C_, 9
	rest 3
	volume_envelope 7, 4
	octave 2
	note G#, 12
	octave 3
	note C_, 12
	note D#, 12
	note D_, 6
	volume_envelope 8, 6
	octave 2
	note A#, 6
	octave 3
	note D_, 6
	note D#, 6
	note F_, 9
	note D#, 3
	note F_, 12
	volume_envelope 7, 4
	note D#, 6
	note D_, 6
	note C_, 6
	octave 2
	note G#, 6
	octave 3
	note C_, 12
	octave 2
	note A#, 6
	octave 3
	note C_, 6
	note D_, 6
	note C_, 6
	volume_envelope 8, 6
	note D_, 6
	note D#, 6
	note F_, 12
	note G_, 12
	sound_jump .loop

Music_SnapBeach_Ch2:
	note_type 8, 8, 3
	rest 3
	duty_cycle 2
	volume_envelope 4, 2
	octave 4
.repeat2:
	note C_, 4
	rest 2
	note C_, 4
	rest 2
	note C_, 4
	rest 2
	note C_, 4
	rest 2
	note C_, 4
	rest 2
	note C_, 4
	rest 2
	sound_loop 2, .repeat2
	note C_, 4
	rest 2
	note C_, 4
	rest 2
	note C_, 4
	rest 2
	note C_, 3
.loop:
	note_type 8, 8, 3
	rest 3
	duty_cycle 2
	volume_envelope 4, 2
	octave 3
.repeat1:
	note G_, 4
	rest 2
	note G_, 4
	rest 2
	note G_, 4
	rest 2
	note G_, 4
	rest 2
	note G_, 4
	rest 2
	note G_, 4
	rest 2
	note G_, 4
	rest 2
	note G_, 4
	rest 2
	sound_loop 2, .repeat1
.repeat3:
	note F_, 4
	rest 2
	note F_, 4
	rest 2
	note F_, 4
	rest 2
	note F_, 4
	rest 2
	sound_loop 2, .repeat3
	sound_call .phrase1
	note G_, 4
	rest 2
	note G_, 4
	rest 2
	note G_, 4
	rest 2
	note G_, 3
	volume_envelope 4, 4
	note E_, 6
	rest 3
	volume_envelope 4, 2
	sound_call .phrase1
	note G_, 3
	volume_envelope 4, 4
	note C_, 6
	note D_, 6
	note G_, 6
	sound_call .phrase2
	rest 2
	note G_, 4
	rest 2
	note G_, 3
	volume_envelope 4, 4
	note F_, 6
	note E_, 6
	note F_, 6
	rest 3
	volume_envelope 4, 2
	note F_, 3
	volume_envelope 4, 4
	note C_, 6
	rest 3
	volume_envelope 4, 2
	note F_, 3
	volume_envelope 4, 4
	octave 2
	note A_, 6
	rest 3
	volume_envelope 4, 2
	octave 3
	note F_, 3
	volume_envelope 4, 4
	note C_, 6
	note D_, 6
	octave 2
	note B_, 6
	rest 3
	volume_envelope 4, 2
	octave 3
	note G_, 3
	volume_envelope 4, 4
	octave 2
	note G_, 6
	rest 3
	volume_envelope 4, 2
	octave 3
	note G_, 3
	volume_envelope 4, 4
	note G_, 6
	sound_call .phrase2
	rest 2
	note G#, 4
	rest 2
	note G#, 3
	volume_envelope 4, 6
	octave 4
	note D_, 6
	note D#, 6
	note F_, 6
	note D#, 6
	note D_, 6
	note D#, 6
	note F_, 12
	note G_, 12
	note F_, 6
	note D#, 6
	note D_, 12
	note C_, 12
	note_type 16, 4, 0
	note G_, 12
	note_type 8, 4, 6
	note F_, 6
	note D#, 6
	note F_, 12
	note D_, 12
	octave 3
	note A#, 12
	volume_envelope 3, 6
	octave 4
	note D_, 12
	sound_jump .loop

.phrase1:
	note G_, 4
	rest 2
	note G_, 4
	rest 2
	note G_, 4
	rest 2
	note G_, 4
	rest 2
	sound_ret

.phrase2:
	rest 3
	volume_envelope 4, 2
	note G_, 3
	volume_envelope 4, 4
	note D_, 6
	rest 3
	volume_envelope 4, 2
	note G_, 4
	sound_ret

Music_SnapBeach_Ch3:
	note_type 8, 1, 13
	octave 2
	sound_call .phrase3
	sound_call .phrase3
.loop:
	note_type 8, 1, 13
	octave 2
	sound_call .phrase3
	sound_call .phrase4
	octave 2
	note D_, 3
	note D_, 3
	octave 1
	note B_, 3
	octave 2
	sound_call .phrase7
	note C_, 3
	sound_call .phrase7
	note C_, 3
	sound_call .phrase4
	octave 2
	note D_, 3
	note D_, 3
	octave 1
	note B_, 3
	octave 2
	sound_call .phrase8
	note E_, 3
	note C_, 3
	sound_call .phrase8
	note E_, 3
	sound_call .phrase2
	note G_, 1
	note D_, 3
	octave 1
	note B_, 3
	octave 2
	sound_call .phrase5
	note F_, 3
	note C_, 3
	sound_call .phrase5
	note F_, 3
	sound_call .phrase2
	note G_, 1
	note D_, 3
	octave 1
	note B_, 3
	sound_call .phrase1
	sound_call .phrase6
	sound_call .phrase1
	sound_call .phrase6
	sound_jump .loop

.phrase1:
	octave 2
	note C_, 2
	note C_, 1
	note C_, 3
	note D#, 3
	note C_, 4
	rest 2
	note C_, 2
	note C_, 1
	octave 1
	note G#, 3
	octave 2
	note C_, 3
	note C_, 2
	note C_, 1
	note C_, 3
	note D#, 3
	note C_, 4
	rest 2
	note C_, 2
	note C_, 1
	octave 1
	note G#, 3
	note G#, 3
	note A#, 2
	note A#, 1
	note A#, 3
	octave 2
	note D_, 2
	note F_, 3
	note D_, 4
	octave 1
	note A#, 2
	octave 2
	note D_, 1
	octave 1
	note A#, 3
	octave 2
	note D_, 3
	note F_, 2
	sound_ret

.phrase2:
	note C_, 3
	note D_, 2
	octave 1
	note B_, 1
	note B_, 3
	note G_, 2
	note G_, 3
	octave 2
	note D_, 4
	note D_, 2
	note D_, 1
	octave 1
	note B_, 3
	octave 2
	note D_, 3
	note G_, 2
	note D_, 1
	note D_, 3
	octave 1
	note B_, 2
	note B_, 3
	octave 2
	note D_, 4
	note D_, 2
	sound_ret

.phrase3:
	note C_, 3
	note C_, 3
	note E_, 3
	note C_, 4
	rest 2
	note C_, 3
	note E_, 3
	note C_, 3
	note C_, 3
	note C_, 3
	note E_, 3
	note C_, 4
	rest 2
	note C_, 3
	note E_, 3
	note C_, 3
	sound_ret

.phrase4:
	note D_, 3
	octave 1
	note B_, 3
	note G_, 4
	rest 5
	octave 2
	note D_, 3
	octave 1
	note B_, 3
	octave 2
	note D_, 3
	note G_, 3
	note D_, 3
	octave 1
	note B_, 4
	rest 5
	sound_ret

.phrase5:
	note F_, 2
	note C_, 1
	note C_, 3
	octave 1
	note A_, 2
	note A_, 3
	octave 2
	note C_, 4
	octave 1
	note A_, 2
	octave 2
	note C_, 1
	sound_ret

.phrase6:
	note D_, 1
	note D_, 3
	octave 1
	note A#, 2
	note A#, 3
	octave 2
	note D_, 4
	note D_, 2
	note F_, 1
	note D_, 3
	octave 1
	note A#, 3
	sound_ret

.phrase7:
	note F_, 3
	note C_, 3
	octave 1
	note A_, 4
	rest 5
	note A_, 3
	octave 2
	note F_, 3
	sound_ret

.phrase8:
	note C_, 2
	note C_, 1
	note C_, 3
	note E_, 3
	note C_, 4
	rest 2
	note C_, 2
	note C_, 1
	sound_ret

Music_SnapBeach_Ch4:
	toggle_noise 7
	drum_speed 8
	rest 16
	rest 2
	drum_note 8, 16
	rest 8
	drum_note 8, 6
	drum_note 1, 5
	drum_note 1, 13
	drum_note 8, 6
	drum_note 1, 5
	drum_note 1, 13
	drum_note 8, 3
	drum_note 8, 3
.loop:
	sound_call .phrase1
	sound_call .phrase2
	drum_note 1, 3
	drum_note 8, 3
	sound_call .phrase3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 2
	drum_note 2, 1
	sound_call .phrase1
	sound_call .phrase2
	drum_note 1, 3
	drum_note 4, 3
	sound_call .phrase3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 2
	drum_note 2, 1
	sound_jump .loop

.phrase1:
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 2, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 2, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 2
	drum_note 2, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 2, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	sound_ret

.phrase2:
	drum_note 1, 3
	drum_note 1, 3
	drum_note 2, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 2
	drum_note 2, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 2, 3
	drum_note 4, 2
	drum_note 1, 1
	sound_ret

.phrase3:
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 2, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 2, 3
	drum_note 4, 2
	drum_note 1, 1
	sound_ret
