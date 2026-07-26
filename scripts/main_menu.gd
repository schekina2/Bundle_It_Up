extends Control

func _ready():
	$PlayButton.pressed.connect(_on_play_pressed)
	$HowToPlayButton.pressed.connect(_on_how_to_play_pressed)

func _on_play_pressed():
	get_tree().change_scene_to_file("res://scenes/Main.tscn")

func _on_how_to_play_pressed():
	var panel = preload("res://scenes/HowToPlayPanel.tscn").instantiate()
	add_child(panel)
