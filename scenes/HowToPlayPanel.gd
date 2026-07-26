extends Control

func _ready():
	$Panel/CloseButton.pressed.connect(func(): queue_free())
