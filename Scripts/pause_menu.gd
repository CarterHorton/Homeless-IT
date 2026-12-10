extends CanvasLayer

@onready var resume_button: Button = $CenterContainer/VBoxContainer/ResumeButton
@onready var quit_button: Button = $CenterContainer/VBoxContainer/QuitButton

func _ready() -> void:
	visible = false
	resume_button.pressed.connect(resume)
	quit_button.pressed.connect(get_tree().quit)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		if get_tree().paused:
			resume()
		else:
			pause()
		get_viewport().set_input_as_handled()

func pause() -> void:
	get_tree().paused = true
	visible = true
	resume_button.grab_focus()

func resume() -> void:
	get_tree().paused = false
	visible = false
