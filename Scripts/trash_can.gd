extends TextureButton

@export var inv: Inv

func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	return data is InvItem
	
func _drop_data(at_position: Vector2, data: Variant) -> void:
	inv.remove(data)
	$"..".update_slots()
