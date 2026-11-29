extends TileMapLayer
# This is a top level controller script for managing exteriors and interiors.
# The script expects the following tree
# MainTileSet (The one this script is attached to)
# |
# | - Area2D (Sends Signal to this script with on_body_entered/exited
# | - Interiors
# |   |_ InteriorDetails
# | - Exteriors
# |   |- ExteriorDetails
# | - Outside (decor outside)
# | - Player (For detection)
# TileMaps
@onready var Interiors = $Interiors
@onready var InteriorDetails = $Interiors/InteriorDetails
@onready var Exteriors = $Exteriors
@onready var ExteriorDeatils = $Exteriors/ExteriorDetails
@onready var Player = $Player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_interiors_entered(body: Node2D) -> void:
	if body.get_groups().has(&"Player"):
		Exteriors.hide()


func _on_interiors_exited(body: Node2D) -> void:
	if body.get_groups().has(&"Player"):
		Exteriors.show()
