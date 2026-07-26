extends CharacterBody2D

var grid_pos: Vector2i = Vector2i(1, 1)
var moving: bool = false

func _ready():
	add_to_group("game")
	position = grid_pos * Global.CELL_SIZE

func _unhandled_input(event):
	if moving:
		return
	var dir = Vector2i.ZERO
	if event.is_action_pressed("ui_right"):
		dir = Vector2i(1, 0)
	elif event.is_action_pressed("ui_left"):
		dir = Vector2i(-1, 0)
	elif event.is_action_pressed("ui_down"):
		dir = Vector2i(0, 1)
	elif event.is_action_pressed("ui_up"):
		dir = Vector2i(0, -1)

	if dir != Vector2i.ZERO:
		try_move(dir)

func try_move(dir: Vector2i):
	var target = grid_pos + dir
	if GridManager.can_move(target, dir):
		grid_pos = target
		moving = true
		var tw = create_tween()
		tw.tween_property(self, "position", Vector2(grid_pos * Global.CELL_SIZE), 0.12)
		tw.finished.connect(func():
			moving = false
			if GridManager.check_blanket_touch(grid_pos):
				restart_current_level()
		)

func restart_current_level():
	get_tree().call_group("game", "on_blanket_touched")

func on_level_won():
	pass
	
