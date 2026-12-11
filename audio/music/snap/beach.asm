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
	vibrato 10, 2, 4
	note_type 8, 8, 3
	rest 3
	duty_cycle 1
	volume_envelope 9, 1
	octave 4
.repeat1:
	note E_, 2
	rest 4
	note E_, 2
	rest 4
	note E_, 2
	rest 4
	note E_, 2
	rest 4
	note E_, 2
	rest 4
	note E_, 2
	rest 4
	sound_loop 2, .repeat1
	note E_, 2
	rest 4
	note E_, 2
	rest 4
	note E_, 2
	rest 4
	note E_, 2
	rest 1
.loop:
	duty_cycle 2
	note_type 8, 9, 3
	octave 4
	note E_, 12
	rest 3
	duty_cycle 1
	volume_envelope 9, 1
	octave 5
	note C_, 2
	rest 10
	note C_, 2
	rest 7
	duty_cycle 2
	volume_envelope 9, 3
	octave 4
	note C_, 6
	note D_, 6
	note G_, 12
	note D_, 12
	rest 3
	duty_cycle 1
	volume_envelope 9, 1
	note B_, 2
	rest 7
	duty_cycle 2
	volume_envelope 9, 3
	note F_, 6
	note E_, 6
	note F_, 12
	note C_, 12
	octave 3
	note A_, 12
	octave 4
	note C_, 6
	note D_, 6
	octave 3
	note B_, 12
	note G_, 12
	octave 4
	note G_, 12
	note D_, 12
	rest 12
	volume_envelope 10, 6
	octave 3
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
	volume_envelope 9, 3
	note G#, 12
	octave 4
	note C_, 12
	note D#, 12
	note D_, 6
	volume_envelope 10, 6
	octave 2
	note A#, 6
	octave 3
	note D_, 6
	note D#, 6
	note F_, 9
	note D#, 2
	rest 1
	note F_, 12
	volume_envelope 9, 3
	octave 4
	note D#, 6
	note D_, 6
	note C_, 6
	octave 3
	note G#, 6
	octave 4
	note C_, 12
	octave 3
	note A#, 6
	octave 4
	note C_, 6
	note D_, 6
	note C_, 6
	volume_envelope 10, 6
	octave 3
	note D_, 6
	note D#, 6
	note F_, 12
	note G_, 12
	sound_jump .loop

Music_SnapBeach_Ch2:
	vibrato 10, 2, 4
	note_type 8, 8, 3
	rest 3
	duty_cycle 0
	volume_envelope 7, 1
	octave 4
.repeat1:
	note C_, 2
	rest 4
	note C_, 2
	rest 4
	note C_, 2
	rest 4
	note C_, 2
	rest 4
	note C_, 2
	rest 4
	note C_, 2
	rest 4
	sound_loop 2, .repeat1
	note C_, 2
	rest 4
	note C_, 2
	rest 4
	note C_, 2
	rest 4
	note C_, 2
	rest 1
.loop:
	note_type 8, 8, 3
	rest 2
	duty_cycle 0
	volume_envelope 7, 1
	octave 3
	sound_call .phrase1
	note G_, 2
	rest 1
	sound_call .phrase1
	note G_, 2
	sound_call .phrase2
	note F_, 2
	sound_call .phrase2
	note F_, 2
	rest 1
	sound_call .phrase1
	note G_, 1
	duty_cycle 2
	volume_envelope 5, 3
	note E_, 6
	rest 3
	duty_cycle 0
	volume_envelope 7, 1
	note G_, 2
	note G_, 2
	rest 2
	note G_, 2
	note G_, 2
	rest 2
	note G_, 2
	sound_call .phrase4
	duty_cycle 2
	volume_envelope 5, 3
	note C_, 6
	note D_, 6
	note G_, 6
	sound_call .phrase3
	sound_call .phrase4
	duty_cycle 2
	volume_envelope 5, 3
	note F_, 6
	note E_, 6
	note F_, 6
	rest 3
	duty_cycle 0
	volume_envelope 7, 1
	note F_, 2
	note F_, 1
	duty_cycle 2
	volume_envelope 5, 3
	note C_, 6
	rest 3
	duty_cycle 0
	volume_envelope 7, 1
	note F_, 2
	note F_, 1
	duty_cycle 2
	volume_envelope 5, 3
	octave 2
	note A_, 6
	rest 3
	duty_cycle 0
	volume_envelope 7, 1
	octave 3
	note F_, 2
	note F_, 1
	duty_cycle 2
	volume_envelope 5, 3
	note C_, 6
	note D_, 6
	octave 2
	note B_, 6
	rest 3
	duty_cycle 0
	volume_envelope 7, 1
	octave 3
	note G_, 2
	note G_, 1
	duty_cycle 2
	volume_envelope 5, 3
	octave 2
	note G_, 6
	rest 3
	duty_cycle 0
	volume_envelope 7, 1
	octave 3
	note G_, 2
	note G_, 1
	duty_cycle 2
	volume_envelope 5, 3
	note G_, 6
	sound_call .phrase3
	note G_, 2
	rest 1
	note G#, 1
	note G#, 2
	note G#, 2
	rest 2
	note G#, 2
	note G#, 1
	duty_cycle 1
	volume_envelope 4, 7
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
	note_type 16, 4, 7
	note G_, 12
	note_type 8, 4, 7
	note F_, 6
	note D#, 6
	note F_, 12
	note D_, 12
	octave 3
	note A#, 12
	octave 4
	note D_, 12
	sound_jump .loop

.phrase1:
	note G_, 1
	note G_, 2
	note G_, 2
	rest 2
	note G_, 2
	note G_, 2
	rest 2
	note G_, 2
	note G_, 2
	rest 2
	note G_, 2
	note G_, 2
	rest 1
	note G_, 1
	note G_, 2
	note G_, 2
	rest 2
	note G_, 2
	note G_, 2
	rest 2
	note G_, 2
	note G_, 2
	rest 2
	note G_, 2
	sound_ret

.phrase2:
	rest 1
	note F_, 1
	note F_, 2
	note F_, 2
	rest 2
	note F_, 2
	note F_, 2
	rest 2
	note F_, 2
	note F_, 2
	rest 2
	note F_, 2
	sound_ret

.phrase3:
	rest 3
	duty_cycle 0
	volume_envelope 7, 1
	note G_, 2
	note G_, 1
	duty_cycle 2
	volume_envelope 5, 3
	note D_, 6
	rest 3
	duty_cycle 0
	volume_envelope 7, 1
	note G_, 2
	sound_ret

.phrase4:
	note G_, 2
	rest 1
	note G_, 1
	note G_, 2
	note G_, 2
	rest 2
	note G_, 2
	note G_, 1
	sound_ret

Music_SnapBeach_Ch3:
	note_type 8, 1, 0
	octave 2
	sound_call .phrase4
	note E_, 2
	rest 1
	note C_, 2
	rest 1
	sound_call .phrase4
	note E_, 2
	rest 1
	note C_, 2
	rest 1
.loop:
	note_type 8, 1, 0
	octave 2
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase5
	note D_, 2
	rest 1
	octave 1
	note B_, 2
	rest 1
	octave 2
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase5
	note D_, 2
	rest 1
	octave 1
	note B_, 2
	sound_call .phrase3
	sound_call .phrase6
	octave 1
	note A#, 2
	sound_call .phrase3
	sound_call .phrase6
	octave 1
	note A#, 2
	rest 1
	sound_jump .loop

.phrase1:
	note C_, 1
	rest 1
	note C_, 1
	note C_, 2
	rest 1
	note E_, 2
	rest 1
	note C_, 2
	rest 4
	note C_, 1
	rest 1
	note C_, 1
	note E_, 2
	rest 1
	note C_, 2
	rest 1
	note C_, 1
	rest 1
	note C_, 1
	note C_, 2
	rest 1
	note E_, 2
	rest 1
	note C_, 2
	rest 4
	note C_, 1
	rest 1
	note C_, 1
	note E_, 2
	rest 1
	note C_, 2
	rest 1
	note D_, 1
	rest 1
	octave 1
	note B_, 1
	note B_, 2
	rest 1
	note G_, 2
	note G_, 2
	rest 1
	octave 2
	note D_, 1
	rest 3
	note D_, 1
	rest 1
	note D_, 1
	octave 1
	note B_, 2
	rest 1
	octave 2
	note D_, 2
	rest 1
	note G_, 1
	rest 1
	note D_, 1
	note D_, 2
	rest 1
	octave 1
	note B_, 2
	note B_, 2
	rest 1
	octave 2
	note D_, 1
	sound_ret

.phrase2:
	rest 3
	note D_, 1
	rest 1
	note G_, 1
	note D_, 2
	rest 1
	octave 1
	note B_, 2
	rest 1
	octave 2
	note F_, 1
	rest 1
	note C_, 1
	note C_, 2
	rest 1
	octave 1
	note A_, 2
	note A_, 2
	rest 1
	octave 2
	note C_, 1
	rest 3
	octave 1
	note A_, 1
	rest 1
	octave 2
	note C_, 1
	note F_, 2
	rest 1
	note C_, 2
	rest 1
	note F_, 1
	rest 1
	note C_, 1
	note C_, 2
	rest 1
	octave 1
	note A_, 2
	note A_, 2
	rest 1
	octave 2
	note C_, 1
	rest 3
	octave 1
	note A_, 1
	rest 1
	octave 2
	note C_, 1
	note F_, 2
	rest 1
	note C_, 2
	rest 1
	note D_, 1
	rest 1
	octave 1
	note B_, 1
	note B_, 2
	rest 1
	note G_, 2
	note G_, 2
	rest 1
	octave 2
	note D_, 1
	rest 3
	sound_ret

.phrase3:
	rest 1
	octave 2
	note C_, 1
	rest 1
	note C_, 1
	note C_, 2
	rest 1
	note D#, 2
	rest 1
	note C_, 2
	rest 4
	note C_, 1
	rest 1
	note C_, 1
	octave 1
	note G#, 2
	rest 1
	octave 2
	note C_, 2
	rest 1
	note C_, 1
	rest 1
	note C_, 1
	note C_, 2
	rest 1
	note D#, 2
	rest 1
	note C_, 2
	rest 4
	note C_, 1
	rest 1
	note C_, 1
	octave 1
	note G#, 2
	rest 1
	note G#, 2
	rest 1
	note A#, 1
	rest 1
	note A#, 1
	note A#, 2
	rest 1
	octave 2
	note D_, 2
	note F_, 2
	rest 1
	note D_, 1
	rest 3
	octave 1
	note A#, 1
	rest 1
	octave 2
	note D_, 1
	octave 1
	note A#, 2
	rest 1
	octave 2
	note D_, 2
	rest 1
	note F_, 1
	rest 1
	note D_, 1
	note D_, 2
	rest 1
	sound_ret

.phrase4:
	note C_, 2
	rest 1
	note C_, 2
	rest 1
	note E_, 2
	rest 1
	note C_, 2
	rest 4
	note C_, 2
	rest 1
	note E_, 2
	rest 1
	note C_, 2
	rest 1
	note C_, 2
	rest 1
	note C_, 2
	rest 1
	note E_, 2
	rest 1
	note C_, 2
	rest 4
	note C_, 2
	rest 1
	sound_ret

.phrase5:
	note D_, 1
	rest 1
	note D_, 1
	octave 1
	note B_, 2
	rest 1
	octave 2
	note D_, 2
	rest 1
	note G_, 1
	rest 1
	note D_, 1
	note D_, 2
	rest 1
	octave 1
	note B_, 2
	note B_, 2
	rest 1
	octave 2
	note D_, 1
	rest 3
	note D_, 1
	rest 1
	note G_, 1
	sound_ret

.phrase6:
	octave 1
	note A#, 2
	note A#, 2
	rest 1
	octave 2
	note D_, 1
	rest 3
	note D_, 1
	rest 1
	note F_, 1
	note D_, 2
	rest 1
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
	drum_note 1, 12
	drum_note 8, 1
	drum_note 8, 3
	drum_note 8, 2
	drum_note 8, 1
.loop:
	sound_call .phrase3
	drum_note 11, 3
	drum_note 1, 3
	sound_call .phrase3
	sound_call .phrase1
	drum_note 1, 2
	drum_note 11, 1
	sound_call .phrase4
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 8, 3
	drum_note 11, 2
	drum_note 6, 1
	drum_note 1, 1
	drum_note 6, 2
	sound_call .phrase4
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 2
	drum_note 8, 1
	drum_note 4, 1
	drum_note 8, 2
	sound_call .phrase1
	drum_note 1, 2
	drum_note 11, 1
	sound_call .phrase2
	drum_note 11, 3
	drum_note 1, 3
	sound_call .phrase2
	drum_note 11, 3
	drum_note 1, 2
	drum_note 11, 1
	sound_call .phrase2
	drum_note 11, 3
	drum_note 1, 2
	drum_note 8, 1
	drum_note 1, 3
	drum_note 5, 3
	drum_note 11, 3
	drum_note 5, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 5, 3
	drum_note 11, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 1, 2
	drum_note 8, 1
	drum_note 11, 3
	drum_note 5, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 5, 2
	drum_note 8, 1
	drum_note 11, 2
	drum_note 6, 1
	drum_note 1, 1
	drum_note 6, 1
	drum_note 11, 1
	sound_jump .loop

.phrase1:
	drum_note 11, 3
	drum_note 1, 2
	drum_note 11, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 11, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 11, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 11, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 11, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 4, 3
	drum_note 11, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 11, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 1, 2
	drum_note 8, 1
	drum_note 11, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 2
	drum_note 8, 1
	drum_note 11, 3
	sound_ret

.phrase2:
	drum_note 1, 3
	drum_note 5, 3
	drum_note 11, 3
	drum_note 5, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 5, 3
	drum_note 11, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 11, 3
	drum_note 5, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 5, 3
	sound_ret

.phrase3:
	drum_note 1, 3
	drum_note 4, 3
	drum_note 11, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 11, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 11, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 3
	sound_ret

.phrase4:
	drum_note 1, 3
	drum_note 4, 3
	drum_note 11, 3
	drum_note 4, 2
	drum_note 1, 1
	drum_note 1, 3
	drum_note 4, 3
	drum_note 11, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 1, 3
	drum_note 11, 3
	sound_ret
