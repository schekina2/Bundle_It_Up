extends Node2D

var grid_pos: Vector2i

func setup(pos: Vector2i):
	grid_pos = pos
	position = pos * Global.CELL_SIZE
