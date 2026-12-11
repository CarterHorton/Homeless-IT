extends Control

@onready var workbench: StaticBody2D = $"../../MainTiles/workbench"
@onready var normalUI: CanvasLayer = $"../../CanvasLayer"
@onready var specialUI: CanvasLayer = $".."
@onready var inv_ui: Control = $"../InvUI"
@onready var inv: Inv = preload("res://Scripts/Resources/workbenchInv.tres")
@onready var slots: Array = $sections.get_children(false)
@onready var trash_can: TextureButton = $TrashCan
var is_open = false


func _ready():
	inv.update.connect(update_slots)
	update_slots()
	close()
	
	
func update_slots():
	for i in range(min (inv.slots.size(), slots.size())):
		slots[i].update(inv.slots[i])

	
func _process(delta):
	if Input.is_action_just_pressed("Inventory"):
		if is_open:
			close()
		else:
			open()

func close():
	specialUI.process_mode = Node.PROCESS_MODE_DISABLED
	normalUI.process_mode = Node.PROCESS_MODE_INHERIT
	inv_ui.close()
	visible = false
	is_open = false

func open():
	normalUI.process_mode = Node.PROCESS_MODE_DISABLED
	specialUI.process_mode = Node.PROCESS_MODE_INHERIT
	inv_ui.open()
	visible = true
	is_open = true

func _on_exit_pressed() -> void:
	close()
	workbench.close()
	
	
