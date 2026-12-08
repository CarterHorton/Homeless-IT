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

@export var CPUItem: InvItem
@export var DriveItem: InvItem
@export var CpuCoolerItem: InvItem
@export var BatteryItem: InvItem
@export var RAMItem: InvItem
@export var TrashItem: InvItem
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
<<<<<<< Updated upstream
=======
	
func randomPart():
	#get random number. Return corrosponding part
	var part = randi_range(0,10)
	var copy
	match part:
		1: 
			copy=Battery.duplicate()
			add_child(copy)
			copy.add_to_group("temp")
			copy.set_meta("item",BatteryItem)
			return copy
		2: 
			copy=CPU.duplicate()
			add_child(copy)
			copy.add_to_group("temp")
			copy.set_meta("item",CPUItem)
			return copy
		3: 
			copy=CpuCooler.duplicate()
			add_child(copy)
			copy.add_to_group("temp")
			copy.set_meta("item",CpuCoolerItem)
			return copy
		4:
			copy=Drive.duplicate()
			add_child(copy)
			copy.add_to_group("temp")
			copy.set_meta("item",DriveItem)
			return copy
		5: 
			copy=RAM.duplicate()
			add_child(copy)
			copy.add_to_group("temp")
			copy.set_meta("item",RAMItem)
			return copy
		_: 
			copy=Trash.duplicate()
			add_child(copy)
			copy.add_to_group("temp")
			copy.set_meta("item",TrashItem)
			return copy


func setParts(slots):
	var output
	var temp1
	var temp2
	var temp3
	#check for dups
	if(slots[0].get_meta("item")==slots[1].get_meta("item")&&slots[2].get_meta("item")==slots[1].get_meta("item")):
		temp1 = slots[0].get_meta("item").duplicate(true)
		temp1.rarity=2
		output = [temp1]
	elif(slots[0].get_meta("item")==slots[1].get_meta("item")&&slots[2].get_meta("item")!=slots[1].get_meta("item")):
		temp1 = slots[0].get_meta("item").duplicate(true)
		temp1.rarity=1
		temp2 = slots[2].get_meta("item").duplicate(true)
		temp2.rarity=0
		output = [temp1,temp2]
	elif(slots[0].get_meta("item")!=slots[1].get_meta("item")&&slots[2].get_meta("item")==slots[1].get_meta("item")):
		temp1 = slots[2].get_meta("item").duplicate(true)
		temp1.rarity=1
		temp2 = slots[0].get_meta("item").duplicate(true)
		temp2.rarity=0
		output = [temp1,temp2]
	elif(slots[0].get_meta("item")!=slots[1].get_meta("item")&&slots[2].get_meta("item")==slots[0].get_meta("item")):
		temp1 = slots[0].get_meta("item").duplicate(true)
		temp1.rarity=1
		temp2 = slots[1].get_meta("item").duplicate(true)
		temp2.rarity=0
		output = [temp1,temp2]
	else:
		temp1 = slots[0].get_meta("item").duplicate(true)
		temp1.rarity=0
		temp2 = slots[1].get_meta("item").duplicate(true)
		temp2.rarity=0
		temp3 = slots[2].get_meta("item").duplicate(true)
		temp3.rarity=0
		output = [temp1,temp2,temp3]
	get_tree().call_group("temp","queue_free")
	return output


func _input(event):
	if event.is_action_pressed("Space"):
		spacePressed = true
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
>>>>>>> Stashed changes
