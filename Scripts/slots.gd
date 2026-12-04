extends Node2D


@onready var CPU = $Cpu
@onready var Drive = $Drive
@onready var CpuCooler = $CpuCooler
@onready var Battery = $Battery
@onready var RAM = $Ram
const LEFT_POS = -35
const RIGHT_POS = 34
const SPINS = 25
const timeoutTimerInit = 0.05

# Have an array with all of the objects.
# Randomly take one off. and put it on a stack
# Then take off the stack in the order that they go on the slots

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.hide()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# Function to spin the slots and return the 3 choices it picked
func spin():
	# Create a temporary timout so we can have the slots slow down
	var timeoutTimer = timeoutTimerInit
	self.show() # Show the slot machine
	var slots = [CPU, Drive, CpuCooler, Battery, RAM]
	var ActualParts = []
	# Iterate for the number of spins before returning what it lands on
	for i in range(SPINS):
		slots.shuffle() # randomize positions in array
		timeoutTimer += 0.01
		for j in range(len(slots)):
			# parts go left to right with spacing defined in variables
			if j == 0:
				slots[j].show()
				slots[j].position.x = LEFT_POS
			elif j == 1:
				slots[j].show()
				slots[j].position.x = 0
			elif j == 2:
				slots[j].show()
				slots[j].position.x = RIGHT_POS
			else:
				slots[j].hide()
		await get_tree().create_timer(timeoutTimer).timeout
		# On last spend add the data to ActualParts
		if i == SPINS - 1:
			ActualParts.append(slots[0])
			ActualParts.append(slots[1])
			ActualParts.append(slots[2])
	await get_tree().create_timer(1).timeout # leave it up for a sec
	self.hide() # hide the slots
	return ActualParts # return the sprites themselves (Should prolly change)
