extends Node

var playback: AudioStreamGeneratorPlayback
var player: AudioStreamPlayer
var phase = 0.0
var note_index = 0
var notes = [261.6, 329.6, 392.0, 523.2, 392.0, 329.6]
var sample_hz = 44100.0
var note_duration = 0.4
var time_in_note = 0.0

func _ready():
	player = AudioStreamPlayer.new()
	var gen = AudioStreamGenerator.new()
	gen.mix_rate = sample_hz
	gen.buffer_length = 0.5
	player.stream = gen
	player.volume_db = -18
	add_child(player)
	player.play()
	playback = player.get_stream_playback()

func _process(delta):
	if playback == null:
		return
	var frames_available = playback.get_frames_available()
	for i in range(frames_available):
		var freq = notes[note_index]
		var sample = sin(phase * TAU) * 0.2
		playback.push_frame(Vector2(sample, sample))
		phase += freq / sample_hz
		if phase > 1.0:
			phase -= 1.0
		time_in_note += 1.0 / sample_hz
		if time_in_note >= note_duration:
			time_in_note = 0.0
			note_index = (note_index + 1) % notes.size()
