extends Node

var walls: Array = []
var boxes: Dictionary = {}
var storage_spots: Array = []
var blanket_pos: Vector2i = Vector2i(-999, -999)

func reset():
	walls.clear()
	boxes.clear()
	storage_spots.clear()
	blanket_pos = Vector2i(-999, -999)

func can_move(target: Vector2i, dir: Vector2i) -> bool:
	if target in walls:
		return false
	if boxes.has(target):
		return try_push_box(target, dir)
	return true

func try_push_box(box_pos: Vector2i, dir: Vector2i) -> bool:
	var new_pos = box_pos + dir
	if new_pos in walls:
		return false
	if boxes.has(new_pos):
		return false
	var box = boxes[box_pos]
	boxes.erase(box_pos)
	boxes[new_pos] = box
	box.move_to(new_pos)
	check_win()
	return true

func check_win():
	for spot in storage_spots:
		if not boxes.has(spot):
			return
	get_tree().call_group("game", "on_level_won")

func check_blanket_touch(pos: Vector2i) -> bool:
	return pos == blanket_pos
