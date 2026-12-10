extends StaticBody2D

# Get SlotsMachine
@onready var Player = %Player
var isOpen = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.get_groups().has(&"Player") and isOpen:
		startTimout()
		var output = await Player.spinWheel()
		#print(output)
		for i in range(len(output)):
			#print(output[i])
			Player.collect(output[i])
			
func startTimout():
	isOpen = false
	await get_tree().create_timer(30).timeout
	isOpen = true
