extends PanelContainer

@onready var label = $RichTextLabel

func _ready():
	self.visible = false

func _on_web_mouse_entered() -> void:
	self.visible = true
	label.text = "Slowly makes money, but easy to run"


func _on_web_mouse_exited() -> void:
	self.visible = false
	label.text = ""


func _on_ai_mouse_entered() -> void:
	self.visible = true
	label.text = "Horrible on parts, but fast"


func _on_ai_mouse_exited() -> void:
	self.visible = false
	label.text = ""
