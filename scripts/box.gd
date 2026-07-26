extends Node2D

var grid_pos: Vector2i

func setup(pos: Vector2i):
	grid_pos = pos
	position = pos * Global.CELL_SIZE

func move_to(new_pos: Vector2i):
	grid_pos = new_pos
	var tw = create_tween()
	tw.tween_property(self, "position", Vector2(new_pos * Global.CELL_SIZE), 0.12)
	tw.parallel().tween_property(self, "scale", Vector2(1.15, 0.85), 0.06)
	tw.tween_property(self, "scale", Vector2(1, 1), 0.06)
