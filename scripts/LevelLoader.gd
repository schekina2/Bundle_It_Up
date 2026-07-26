extends Node

var current_level_index = 0

var levels = [
	[
		"#########",
		"#.......#",
		"#.B...B.#",
		"#.......#",
		"#.P..B..#",
		"#.S.S.S.#",
		"#########",
	],
	[
		"##########",
		"#.P......#",
		"#.B.B.S.B#",
		"#........#",
		"#...S..B.#",
		"#........#",
		"#.S.....S#",
		"##########",
	],
	[
		"###########",
		"#.........#",
		"#B...B...B#",
		"#....B....#",
		"#.P....B..#",
		"#.........#",
		"#S.S.S.S.S#",
		"#.........#",
		"###########",
	],
]

var box_scene = preload("res://scenes/Box.tscn")
var wall_scene = preload("res://scenes/Wall.tscn")
var spot_scene = preload("res://scenes/StorageSpot.tscn")
var blanket_scene = preload("res://scenes/Blanket.tscn")
var player_scene = preload("res://scenes/Player.tscn")

func load_level(index: int, parent: Node) -> Node:
	GridManager.reset()
	for child in parent.get_children():
		child.queue_free()

	var layout = levels[index]
	var player_node = null

	for y in range(layout.size()):
		var row = layout[y]
		for x in range(row.length()):
			var c = row[x]
			var pos = Vector2i(x, y)
			match c:
				"#":
					var w = wall_scene.instantiate()
					parent.add_child(w)
					w.setup(pos)
				"B":
					var b = box_scene.instantiate()
					parent.add_child(b)
					b.setup(pos)
					GridManager.boxes[pos] = b
				"S":
					var s = spot_scene.instantiate()
					parent.add_child(s)
					s.setup(pos)
				"K":
					var k = blanket_scene.instantiate()
					parent.add_child(k)
					k.setup(pos)
					GridManager.blanket_pos = pos
				"P":
					player_node = player_scene.instantiate()
					parent.add_child(player_node)
					player_node.grid_pos = pos
					player_node.position = pos * Global.CELL_SIZE

	return player_node
