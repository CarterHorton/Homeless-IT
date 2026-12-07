extends Node2D


@onready var CPU = $Parts/Cpu
@onready var Drive = $Parts/Drive
@onready var CpuCooler = $Parts/CpuCooler
@onready var Battery = $Parts/Battery
@onready var RAM = $Parts/Ram
@onready var Trash = $Parts/Trash
var spacePressed = false
const LEFT_POS = -35
const RIGHT_POS = 34
const SPINS = 10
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
	var slots = []
	var ActualParts = [null, null, null] 
	# Iterate for the number of spins before returning what it lands on
	while ActualParts[2]==null:
		#slots.shuffle() # randomize positions in array
		timeoutTimer += 0

		for j in range(4):
			# parts go left to right with spacing defined in variables
			slots.append(randomPart())
			if j == 0 && ActualParts[0]==null:
				slots[j].show()
				slots[j].position.x = LEFT_POS
			elif j == 1 && ActualParts[1]==null:
				slots[j].show()
				slots[j].position.x = 0
			elif j == 2 && ActualParts[2]==null:
				slots[j].show()
				slots[j].position.x = RIGHT_POS
		if spacePressed==true:
			spacePressed=false
			if ActualParts[0]==null:
				ActualParts[0]=slots[0]
			elif ActualParts[1]==null:
				ActualParts[1]=slots[1]
			else:
				ActualParts[2]=slots[2]
		await get_tree().create_timer(timeoutTimer).timeout
		# On last spend add the data to ActualParts
		slots.clear()
	await get_tree().create_timer(1).timeout # leave it up for a sec
	ActualParts=setParts(ActualParts)
	self.hide() # hide the slots
	return ActualParts # return the sprites themselves (Should prolly change)
	
func randomPart():
	#get random number. Return corrosponding part
	var part = randi_range(0,10)
	var copy
	match part:
		1: 
			copy=Battery.duplicate()
			add_child(copy)
			copy.add_to_group("temp")
			copy.set_meta("name",Battery.name)
			return copy
		2: 
			copy=CPU.duplicate()
			add_child(copy)
			copy.add_to_group("temp")
			copy.set_meta("name",CPU.name)
			return copy
		3: 
			copy=CpuCooler.duplicate()
			add_child(copy)
			copy.add_to_group("temp")
			copy.set_meta("name",CpuCooler.name)
			return copy
		4:
			copy=Drive.duplicate()
			add_child(copy)
			copy.add_to_group("temp")
			copy.set_meta("name",Drive.name)
			return copy
		5: 
			copy=RAM.duplicate()
			add_child(copy)
			copy.add_to_group("temp")
			copy.set_meta("name",RAM.name)
			return copy
		_: 
			copy=Trash.duplicate()
			add_child(copy)
			copy.add_to_group("temp")
			copy.set_meta("name",Trash.name)
			return copy


func setParts(slots):
	var output
	#check for dups
	if(slots[0].get_meta("name")==slots[1].get_meta("name")&&slots[2].get_meta("name")==slots[1].get_meta("name")):
		output = [[slots[0].get_meta("name"),2]]
	elif(slots[0].get_meta("name")==slots[1].get_meta("name")&&slots[2].get_meta("name")!=slots[1].get_meta("name")):
		output = [[slots[0].get_meta("name"),1],[slots[2].get_meta("name"),0]]
	elif(slots[0].get_meta("name")!=slots[1].get_meta("name")&&slots[2].get_meta("name")==slots[1].get_meta("name")):
		output = [[slots[0].get_meta("name"),0],[slots[2].get_meta("name"),1]]
	elif(slots[0].get_meta("name")!=slots[1].get_meta("name")&&slots[2].get_meta("name")==slots[0].get_meta("name")):
		output = [[slots[0].get_meta("name"),1],[slots[1].get_meta("name"),0]]
	else:
		output = [[slots[0].get_meta("name"),0],[slots[1].get_meta("name"),0],[slots[2].get_meta("name"),0]]
	get_tree().call_group("temp","queue_free")
	return output


func _input(event):
	if event.is_action_pressed("Space"):
		spacePressed = true
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
