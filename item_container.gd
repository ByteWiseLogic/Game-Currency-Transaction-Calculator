extends BoxContainer


signal item_deleted(item: Item)
signal item_changed()


var item_id: int

var item: Item


func _on_gold_spin_box_value_changed(value: float) -> void:
	item.gold_value = roundi(value)
	item_changed.emit()


func _on_silver_spin_box_value_changed(value: float) -> void:
	item.silver_value = roundi(value)
	item_changed.emit()


func _on_copper_spin_box_value_changed(value: float) -> void:
	item.copper_value = roundi(value)
	item_changed.emit()


func _on_delete_button_pressed() -> void:
	item_deleted.emit(item)
	queue_free()
