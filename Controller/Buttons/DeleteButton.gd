#DeleteButton.gd
extends Button

var current_indice : int = 0

func _on_pressed() -> void:
	print("Bouton delete")
	InventoryManager.remove_item_from_index(current_indice)

func _on_button_pressed(arg: int) -> void:
	current_indice = arg

func _on_button_slot_pressed(indice: Variant) -> void:
	current_indice = indice
