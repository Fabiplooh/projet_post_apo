extends Node

signal direction_changed(direction: Vector2)
signal inventory_toggled

func _process(_delta):
	var direction := Vector2(
		Input.get_axis("ui_left", "ui_right"),
		Input.get_axis("ui_up", "ui_down")
	)

	direction = direction.normalized()
	direction_changed.emit(direction)

func _input(event):
	if event.is_action_pressed("inventory"):
		inventory_toggled.emit()
