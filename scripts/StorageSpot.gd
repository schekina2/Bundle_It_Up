extends Node2D

func setup(pos: Vector2i):
	position = pos * Global.CELL_SIZE
	GridManager.storage_spots.append(pos)
