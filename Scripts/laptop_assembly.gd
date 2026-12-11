extends Control

@onready var player: Node2D = %Player
@onready var workbench: StaticBody2D = $"../../MainTiles/workbench"
@onready var normalUI: CanvasLayer = $"../../CanvasLayer"
@onready var specialUI: CanvasLayer = $".."
@onready var inv_ui: Control = $"../InvUI"
@onready var inv: Inv = preload("res://Scripts/Resources/workbenchInv.tres")
@onready var slots: Array = $sections.get_children(false)
var assembleServer: server
var serverNumber = 1
var is_open = false


func _ready():
	inv.update.connect(update_slots)
	for slot in slots:
		slot.inv = inv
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
	

func _on_assembly_pressed() -> void:
	var CPU
	var RAM
	var DRV
	var BAT
	var COL
	for slot in inv.slots:
		if slot.item==null:
			return

	
	for slot in inv.slots:
		var item = slot.item
		var mult
		match item.rarity:
			0:
				mult = 1.0
			1:
				mult = 2.0
			2: 
				mult = 3.0
		match item.name:
			"CPU":
				CPU = part.new("CPU", item.partLife*mult)
			"RAM":
				RAM = part.new("RAM", item.partLife*mult)
			"Drive":
				DRV = part.new("DRV", item.partLife*mult)
			"CPUCooler":
				COL = part.new("COL", item.partLife*mult)
			"Battery":
				BAT = part.new("BAT", item.partLife*mult)
			_:
				print("invalid component Name: "+ item.name)
				return
		
	assembleServer = server.new("Server "+str(serverNumber),CPU,RAM,DRV,BAT,COL)
	serverNumber+=1
	player.addNewServer(assembleServer)
	for slot in inv.slots:
		slot.item=null
		
	inv.update.emit()
	
	
