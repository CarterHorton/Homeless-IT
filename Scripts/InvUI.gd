extends Control

@onready var inv: Inv = preload("res://Scripts/Resources/playerInv.tres")
@onready var slots: Array = $NinePatchRect/GridContainer.get_children()
@onready var trash_can: TextureButton = $TrashCan
@onready var laptop_assembly: Control = $"../../CanvasLayer2/LaptopAssembly"
var is_open = false
var startup = true

func _ready():
	inv.update.connect(update_slots)
	for slot in slots:
		slot.inv = inv
	update_slots()
	close()
	
func update_slots():
	for i in range(min (inv.slots.size(), slots.size())):
		slots[i].update(inv.slots[i])
	if !startup:
		laptop_assembly.update_slots()
	else:
		startup=false

func _process(delta):
	if Input.is_action_just_pressed("Inventory"):
		if is_open:
			close()
		else:
			open()

func close():
	visible = false
	is_open = false

func open():
	visible = true
	is_open = true
