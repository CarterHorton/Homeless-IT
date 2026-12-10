extends Control

@onready var back_button: Button = $CenterContainer/VBoxContainer/BackButton

func _ready() -> void:
	back_button.pressed.connect(go_back)
	back_button.grab_focus()

func go_back() -> void:
	get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")
