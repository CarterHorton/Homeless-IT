extends Node2D

@onready var Player = $CharacterBody2D
@export var inv: Inv = preload("res://Scripts/Resources/playerInv.tres")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func spinWheel():
	return await Player.spinWheel()

func openWorkbench():
	Player.canMove = false
	
	
func collect(item):
	inv.insert(item)
	
