extends TextureButton

#@export var inv: Inv
#@export var workbench: Inv
#@onready var slot: Panel = $"../NinePatchRect/GridContainer/InvUISlot1"
func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	return data is Dictionary and data.has("sourceInv") and data.has("sourceSlot")
	
func _drop_data(at_position: Vector2, data: Variant) -> void:
	var sourceInv: Inv = data["sourceInv"]
	var sourceSlot: InvSlot = data["sourceSlot"]
	
	if sourceSlot.item == null:
		return
	sourceSlot.item = null
	sourceInv.update.emit()
