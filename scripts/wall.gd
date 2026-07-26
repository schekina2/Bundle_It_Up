extends StaticBody2D

func setup(pos: Vector2i):
	position = pos * Global.CELL_SIZE
	GridManager.walls.append(pos)
