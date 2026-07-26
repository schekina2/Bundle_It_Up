extends Control

var muted = false

func _ready():
	$PlayButton.pressed.connect(_on_play_pressed)
	$MuteButton.pressed.connect(_on_mute_pressed)
	$HowToPlayButton.pressed.connect(_on_how_to_play_pressed)

func _on_play_pressed():
	get_tree().change_scene_to_file("res://scenes/Main.tscn")

func _on_mute_pressed():
	muted = not muted
	AudioServer.set_bus_mute(0, muted)
	if muted:
		$MuteButton.text = "🔇 Son coupé"
	else:
		$MuteButton.text = "🔊 Son activé"

func _on_how_to_play_pressed():
	var panel = preload("res://scenes/HowToPlayPanel.tscn").instantiate()
	add_child(panel)
