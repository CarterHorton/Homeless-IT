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
		for slot in slots:
			if slot != ActualParts[0] and slot != ActualParts[1] and slot != ActualParts[2]:
				slot.visible = false
		slots.clear()
	await get_tree().create_timer(1).timeout # leave it up for a sec
	ActualParts=setParts(ActualParts)
	self.hide() # hide the slots
	return ActualParts # return the sprites themselves (Should prolly change)

	
func randomPart():
	#get random number. Return corrosponding part
	var part = randi_range(1,10)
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
		
