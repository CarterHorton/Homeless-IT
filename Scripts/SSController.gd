extends Control

@onready var mainLabel = $VBoxContainer/Label
@onready var ServerName = $VBoxContainer/ServerName
@onready var WebBtn = $VBoxContainer/Web
@onready var AIBtn = $VBoxContainer/AI

signal btnClicked(name: String)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func changeMainLabel(newString):
	mainLabel.text = newString

func changeServerName(newServerName):
	ServerName.text = newServerName
	
func hideButtons():
	WebBtn.visible = false
	AIBtn.visible = false
	
func showButtons():
	WebBtn.visible = true
	AIBtn.visible = true


func _on_web_pressed() -> void:
	btnClicked.emit("WebServer")


func _on_ai_pressed() -> void:
	btnClicked.emit("AI")


func _on_next_pressed() -> void:
	btnClicked.emit("Next")


func _on_back_pressed() -> void:
	btnClicked.emit("Back")
