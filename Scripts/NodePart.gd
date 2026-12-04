extends Node2D

@onready var Sprite = $Sprite2D
var thisPart

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	thisPart = part.new("RAM")
	# Below is the function to define a texture to the sprite
	Sprite.texture = load(thisPart.associatedSprite)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
