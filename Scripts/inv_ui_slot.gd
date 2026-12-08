extends Panel


@onready var itemVisual: Sprite2D = $CenterContainer/Panel/itemDisplay
@onready var rarity: Label = $CenterContainer/Panel/Label
var inventory_slot: InvSlot

func update(slot: InvSlot):
	inventory_slot = slot
	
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
	if inventory_slot == null or inventory_slot.item == null:
		return null
		
	return inventory_slot.item
	
