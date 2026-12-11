extends Panel


@onready var itemVisual: Sprite2D = $CenterContainer/Panel/itemDisplay
@onready var rarity: Label = $CenterContainer/Panel/Label
@export var inv: Inv
@export var acceptedItemName: String = ""
var inventorySlot: InvSlot

func update(slot: InvSlot):
	inventorySlot = slot
	
	if !slot.item:
		itemVisual.visible = false
		rarity.visible=false
	else:
		itemVisual.visible=true
		itemVisual.texture = slot.item.texture
		rarity.visible=true
		match slot.item.rarity:
			0:
				rarity.text=str("common")
				rarity.add_theme_color_override("font_color",Color(1,1,1))
				rarity.add_theme_font_size_override("font_size", 7)
			1:
				rarity.text=str("rare")
				rarity.add_theme_color_override("font_color",Color(0.704, 1.661, 2.053))
				rarity.add_theme_font_size_override("font_size", 12)
			2:
				rarity.text=str("ultra")
				rarity.add_theme_color_override("font_color",Color(0.788, 0.251, 0.969))
				rarity.add_theme_font_size_override("font_size", 12)

func _get_drag_data(at_position):
	if inventorySlot == null or inventorySlot.item == null:
		return null
		
	return {"sourceInv": inv,"sourceSlot": inventorySlot}
	
func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	if not data is Dictionary or not data.has("sourceSlot"):
		return false
	var item = data["sourceSlot"].item
	
	if item==null:
		return false
	elif acceptedItemName == "":
		return true
	else:
		return item.name==acceptedItemName
	
	return data is Dictionary and data.has("sourceInv") and data.has("sourceSlot")
	
func _drop_data(at_position: Vector2, data: Variant) -> void:
	var sourceInv: Inv = data["sourceInv"]
	var sourceSlot: InvSlot = data["sourceSlot"]
	
	if sourceInv==inv and sourceSlot==inventorySlot:
		return
		
	var temp = inventorySlot.item
	inventorySlot.item = sourceSlot.item
	sourceSlot.item = temp
	
	sourceInv.update.emit()
	if sourceInv != inv:
		inv.update.emit()
func update_slots():
	if $".".get_parent() == %GridContainer:
		$"../../..".update_slots()
	else:
		$"../..".update_slots()
