extends Node2D

var level_container: Node2D
var win_label: Label

func _ready():
	add_to_group("game")
	level_container = Node2D.new()
	add_child(level_container)
	create_win_label()
	start_level(0)

func start_level(index: int):
	LevelLoader.current_level_index = index
	LevelLoader.load_level(index, level_container)
	win_label.visible = false

func on_level_won():
	win_label.visible = true
	await get_tree().create_timer(1.2).timeout
	var next = LevelLoader.current_level_index + 1
	if next < LevelLoader.levels.size():
		start_level(next)
	else:
		win_label.text = "Bravo, tout est rangé ! 🎉"

func create_win_label():
	win_label = Label.new()
	win_label.text = "Niveau rangé ! ✨"
	win_label.add_theme_font_size_override("font_size", 32)
	win_label.position = Vector2(300, 50)
	win_label.visible = false
	add_child(win_label)
