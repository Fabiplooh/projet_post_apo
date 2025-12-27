#SlotButton.gd
extends Button

@onready var container = $VBoxContainer

func _on_pressed() -> void:
	container.visible = not container.visible
