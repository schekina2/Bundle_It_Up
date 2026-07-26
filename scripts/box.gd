extends Node2D

var grid_pos: Vector2i
var push_sound: AudioStreamPlayer

func setup(pos: Vector2i):
	grid_pos = pos
	position = pos * Global.CELL_SIZE
	push_sound = AudioStreamPlayer.new()
	push_sound.stream = load("res://assets/sounds/pop.mp3")
	add_child(push_sound)

func move_to(new_pos: Vector2i):
	grid_pos = new_pos
	push_sound.play()
	var tw = create_tween()
	tw.tween_property(self, "position", Vector2(new_pos * Global.CELL_SIZE), 0.12)
	tw.parallel().tween_property(self, "scale", Vector2(1.15, 0.85), 0.06)
	tw.tween_property(self, "scale", Vector2(1, 1), 0.06)
