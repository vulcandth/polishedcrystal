; Pokémon Snap — Tunnel
; Music by Ikuko Mimori

Music_SnapTunnel:
	channel_count 4
	channel 1, Music_SnapTunnel_Ch1
	channel 2, Music_SnapTunnel_Ch2
	channel 3, Music_SnapTunnel_Ch3
	channel 4, Music_SnapTunnel_Ch4

Music_SnapTunnel_Ch1:
	tempo 174
	volume 7, 7
	vibrato 10, 2, 4
.loop:
	duty_cycle 2
	note_type 6, 6, 7
	octave 2
	note A_, 16
	note A_, 16
	note_type 12, 6, 7
	note A_, 16
	octave 3
	note_type 6, 6, 7
	note C_, 16
	note_type 12, 6, 7
	note C_, 16
	note_type 6, 6, 7
	note D_, 16
	note_type 12, 6, 7
	note E_, 16
	note F_, 16
	note E_, 12
	note_type 6, 6, 7
	note C_, 8
	note D_, 16
	note E_, 16
	sound_jump .loop

Music_SnapTunnel_Ch2:
	vibrato 10, 2, 4
.loop:
	duty_cycle 1
	note_type 6, 6, 1
	sound_call .phrase1
	sound_call .phrase3
	note A_, 2
	rest 2
	sound_call .phrase1
	sound_call .phrase2
	octave 2
	note A_, 2
	sound_call .phrase2
	octave 2
	note A_, 2
	sound_call .phrase3
	note A_, 2
	rest 2
	sound_jump .loop

.phrase1:
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	rest 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	rest 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	octave 2
	note A_, 2
	sound_ret

.phrase2:
	octave 3
	note C_, 2
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	rest 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	sound_ret

.phrase3:
	octave 3
	note C_, 2
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note C_, 2
	sound_ret

Music_SnapTunnel_Ch3:
.loop:
	note_type 6, 1, 1
	sound_call .phrase1
	sound_call .phrase2
	sound_call .phrase1
	sound_call .phrase2
	sound_jump .loop

.phrase1:
	octave 2
	note A_, 4
	rest 4
	octave 3
	note D#, 4
	note E_, 4
	rest 4
	note D#, 4
	note E_, 4
	rest 12
	note G_, 4
	note F#, 4
	rest 4
	note D#, 4
	note E_, 4
	rest 4
	octave 2
	note A_, 4
	rest 4
	octave 3
	note D#, 4
	note E_, 4
	rest 4
	note D#, 4
	sound_ret

.phrase2:
	note E_, 4
	rest 12
	note G_, 4
	note F#, 4
	rest 4
	note D#, 4
	note E_, 4
	rest 4
	sound_ret

Music_SnapTunnel_Ch4:
	toggle_noise 7
	drum_speed 6
.loop:
	sound_call .phrase1
	sound_call .phrase2
	drum_note 12, 2
	sound_call .phrase1
	sound_call .phrase2
	drum_note 12, 2
	sound_jump .loop

.phrase1:
	drum_note 3, 4
	drum_note 4, 4
	drum_note 12, 4
	drum_note 4, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 12, 4
	drum_note 12, 4
	drum_note 11, 4
	drum_note 3, 4
	drum_note 4, 4
	drum_note 12, 4
	drum_note 4, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 1, 4
	drum_note 12, 4
	drum_note 11, 4
	drum_note 3, 4
	drum_note 4, 4
	drum_note 12, 4
	drum_note 4, 3
	drum_note 1, 1
	drum_note 12, 4
	sound_ret

.phrase2:
	drum_note 12, 4
	drum_note 12, 4
	drum_note 11, 4
	drum_note 3, 4
	drum_note 4, 4
	drum_note 12, 4
	drum_note 4, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 1, 4
	drum_note 12, 4
	drum_note 11, 2
	sound_ret
