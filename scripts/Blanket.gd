extends Node2D

var grid_pos: Vector2i
var shape = [Vector2i(0, 0), Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1)]

func setup(pos: Vector2i):
	grid_pos = pos
	position = pos * Global.CELL_SIZE

func covered_positions() -> Array:
	var result = []
	for offset in shape:
		result.append(grid_pos + offset)
	return result

func move_to(new_pos: Vector2i):
	grid_pos = new_pos
	var tw = create_tween()
	tw.tween_property(self, "position", Vector2(new_pos * Global.CELL_SIZE), 0.12)
