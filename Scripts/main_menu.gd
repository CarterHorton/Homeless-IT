extends Control

@onready var start_button: Button = $CenterContainer/VBoxContainer/StartButton
@onready var controls_button: Button = $CenterContainer/VBoxContainer/ControlsButton
@onready var quit_button: Button = $CenterContainer/VBoxContainer/QuitButton

func _ready() -> void:
	start_button.pressed.connect(start_game)
	controls_button.pressed.connect(open_controls)
	quit_button.pressed.connect(get_tree().quit)
	start_button.grab_focus()

func start_game() -> void:
	get_tree().change_scene_to_file("res://Scenes/city_2.tscn")

func open_controls() -> void:
	get_tree().change_scene_to_file("res://Scenes/ControlsMenu.tscn")


func _on_credits_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Credits.tscn")
