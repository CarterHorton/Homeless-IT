extends StaticBody2D

# Get SlotsMachine
@onready var Player = %Player
@onready var Character = %Player/CharacterBody2D
@onready var canvas_layer: CanvasLayer = $"../../CanvasLayer"
@onready var canvas_layer_2: CanvasLayer = $"../../CanvasLayer2"
@onready var laptop_assembly: Control = $"../../CanvasLayer2/LaptopAssembly"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.get_groups().has(&"Player"):
		Character.canMove=false
		laptop_assembly.open()

func close():
	Character.canMove=true
