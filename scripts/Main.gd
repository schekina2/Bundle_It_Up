extends Node2D

var level_container: Node2D
var win_label: Label
var level_label: Label
var reset_button: Button
var win_sound: AudioStreamPlayer
var push_sound: AudioStreamPlayer
var game_over: bool = false

func _ready():
	add_to_group("game")
	Global.reset_score()
	level_container = Node2D.new()
	add_child(level_container)
	create_hud()
	start_level(0)

func start_level(index: int):
	game_over = false
	reset_button.visible = true
	LevelLoader.current_level_index = index
	LevelLoader.load_level(index, level_container)
	win_label.visible = false

	level_label.text = "Niveau " + str(index + 1) + "/" + str(LevelLoader.levels.size())

func on_level_won():
	win_sound.play()
	win_label.visible = true
	win_label.text = "✨ Niveau rangé ! ✨"
	await get_tree().create_timer(1.4).timeout

	var next = LevelLoader.current_level_index + 1
	if next < LevelLoader.levels.size():
		start_level(next)
	else:
		game_over = true
		reset_button.visible = false
		win_label.text = "Jeu terminé !\nScore : " + str(Global.total_moves) + " mouvements\nAppuie sur ESPACE pour recommencer"

func _unhandled_input(event):
	if game_over and event.is_action_pressed("ui_select"):
		start_level(0)
		Global.reset_score()

func _on_reset_pressed():
	if not game_over:
		start_level(LevelLoader.current_level_index)

func create_hud():
	win_label = Label.new()
	win_label.text = "Niveau rangé ! ✨"
	win_label.add_theme_font_size_override("font_size", 32)
	win_label.add_theme_color_override("font_color", Color("#4A4A4A"))
	win_label.add_theme_color_override("font_outline_color", Color("#FFFFFF"))
	win_label.add_theme_constant_override("outline_size", 6)
	win_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	win_label.size = Vector2(700, 150)
	win_label.position = Vector2(150, 30)
	win_label.autowrap_mode = TextServer.AUTOWRAP_WORD
	win_label.visible = false
	add_child(win_label)

	level_label = Label.new()
	level_label.add_theme_font_size_override("font_size", 22)
	level_label.add_theme_color_override("font_color", Color("#4A4A4A"))
	level_label.position = Vector2(20, 20)
	add_child(level_label)

	reset_button = Button.new()
	reset_button.text = "🛏️ Tout ranger"
	reset_button.add_theme_font_size_override("font_size", 18)
	reset_button.position = Vector2(20, 60)
	reset_button.size = Vector2(160, 45)
	reset_button.pressed.connect(_on_reset_pressed)
	add_child(reset_button)

	win_sound = AudioStreamPlayer.new()
	add_child(win_sound)
	push_sound = AudioStreamPlayer.new()
	add_child(push_sound)
