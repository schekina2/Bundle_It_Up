extends Control

var click_sound: AudioStreamPlayer

func _ready():
	click_sound = AudioStreamPlayer.new()
	click_sound.stream = load("res://assets/sounds/click.mp3")
	add_child(click_sound)

	$PlayButton.pressed.connect(_on_play_pressed)
	$HowToPlayButton.pressed.connect(_on_how_to_play_pressed)

func _on_play_pressed():
	click_sound.play()
	await get_tree().create_timer(0.15).timeout
	get_tree().change_scene_to_file("res://scenes/Main.tscn")

func _on_how_to_play_pressed():
	click_sound.play()
	var panel = preload("res://scenes/HowToPlayPanel.tscn").instantiate()
	add_child(panel)
