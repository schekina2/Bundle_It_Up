extends Node

var walls: Array = []
var boxes: Dictionary = {}
var storage_spots: Array = []
var blanket = null

func reset():
	walls.clear()
	boxes.clear()
	storage_spots.clear()
	blanket = null

func can_move(target: Vector2i, dir: Vector2i) -> bool:
	if target in walls:
		return false
	if boxes.has(target):
		return try_push_box(target, dir)
	if blanket != null and target in blanket.covered_positions():
		return try_push_blanket(dir)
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

func try_push_blanket(dir: Vector2i) -> bool:
	var covered = blanket.covered_positions()
	var new_covered = []
	for c in covered:
		new_covered.append(c + dir)

	for nc in new_covered:
		if nc in walls:
			return false
		if boxes.has(nc) and not (nc - dir) in covered:
			return false

	blanket.grid_pos += dir
	blanket.move_to(blanket.grid_pos)

	var moved_boxes = {}
	for c in covered:
		if boxes.has(c):
			moved_boxes[c] = boxes[c]

	for c in moved_boxes.keys():
		var box = moved_boxes[c]
		boxes.erase(c)
		var new_pos = c + dir
		boxes[new_pos] = box
		box.move_to(new_pos)

	check_win()
	return true

func check_win():
	for spot in storage_spots:
		if not boxes.has(spot):
			return
	get_tree().call_group("game", "on_level_won")
