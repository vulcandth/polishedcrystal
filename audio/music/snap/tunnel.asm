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
	vibrato 14, 1, 4
.loop:
	duty_cycle 2
	note_type 6, 5, 0
	octave 2
	note A_, 16
	note A_, 16
	note_type 12, 5, 0
	note A_, 16
	octave 3
	note_type 6, 5, 0
	note C_, 16
	note_type 12, 5, 0
	note C_, 16
	note_type 6, 5, 0
	note D_, 16
	note_type 12, 5, 0
	note E_, 16
	note F_, 16
	note E_, 12
	note_type 6, 5, 0
	note C_, 8
	note D_, 16
	note E_, 16
	sound_jump .loop

Music_SnapTunnel_Ch2:
.loop:
	duty_cycle 2
	note_type 6, 3, 2
	sound_call .phrase1
	octave 3
	note A_, 4
	sound_call .phrase1
	sound_call .phrase2
	octave 2
	note A_, 4
	sound_call .phrase2
	octave 2
	note A_, 4
	octave 3
	note A_, 4
	sound_jump .loop

.phrase1:
	octave 2
	note A_, 4
	octave 3
	note A_, 4
	note C_, 4
	octave 2
	note A_, 4
	octave 3
	note A_, 4
	note C_, 4
	octave 2
	note A_, 4
	octave 3
	note A_, 4
	octave 2
	note A_, 4
	octave 3
	note A_, 4
	note C_, 4
	octave 2
	note A_, 4
	octave 3
	note A_, 4
	note C_, 4
	octave 2
	note A_, 4
	octave 3
	note A_, 4
	octave 2
	note A_, 4
	octave 3
	note A_, 4
	note C_, 4
	octave 2
	note A_, 4
	octave 3
	note A_, 4
	note C_, 4
	octave 2
	note A_, 4
	sound_ret

.phrase2:
	octave 3
	note A_, 4
	octave 2
	note A_, 4
	octave 3
	note A_, 4
	note C_, 4
	octave 2
	note A_, 4
	octave 3
	note A_, 4
	note C_, 4
	sound_ret

Music_SnapTunnel_Ch3:
.loop:
	note_type 6, 1, 13
	sound_call .phrase1
	note E_, 5
	rest 11
	note G_, 4
	note F#, 5
	rest 3
	note D#, 4
	note E_, 5
	rest 3
	sound_call .phrase1
	note E_, 5
	rest 11
	note G_, 4
	note F#, 5
	rest 3
	note D#, 4
	note E_, 6
	rest 2
	sound_jump .loop

.phrase1:
	octave 1
	note A_, 5
	rest 3
	octave 2
	note D#, 4
	note E_, 5
	rest 3
	note D#, 4
	note E_, 5
	rest 11
	note G_, 4
	note F#, 5
	rest 3
	note D#, 4
	note E_, 5
	rest 3
	octave 1
	note A_, 5
	rest 3
	octave 2
	note D#, 4
	note E_, 5
	rest 3
	note D#, 4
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
	drum_note 7, 4
	drum_note 4, 4
	drum_note 12, 4
	drum_note 4, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 12, 4
	drum_note 12, 4
	drum_note 2, 4
	drum_note 7, 4
	drum_note 4, 4
	drum_note 12, 4
	drum_note 4, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 1, 4
	drum_note 12, 4
	drum_note 2, 4
	drum_note 7, 4
	drum_note 4, 4
	drum_note 12, 4
	drum_note 4, 3
	drum_note 1, 1
	drum_note 12, 4
	sound_ret

.phrase2:
	drum_note 12, 4
	drum_note 12, 4
	drum_note 2, 4
	drum_note 7, 4
	drum_note 4, 4
	drum_note 12, 4
	drum_note 4, 3
	drum_note 1, 1
	drum_note 12, 4
	drum_note 1, 4
	drum_note 12, 4
	drum_note 2, 2
	sound_ret
