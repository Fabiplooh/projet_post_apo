#SlotButton.gd
extends Button

signal slot_pressed(indice)

var indice: int = 0

var button_box: VBoxContainer = null
@export var container_path : NodePath

static var active_slot = null

func _ready():
	#Permets de mettre a jour automatiquement le numéro de slot
	if indice == 0:
		var parent_name = get_parent().get_parent().name  # ex: "Slot1"
		var test=parent_name.split("Slot")
		print(test[1])
		indice = int(test[1]) -1

		
	if container_path != null:
		button_box = get_node(container_path) as VBoxContainer
		if button_box == null:
			push_error("Le node spécifié n'est pas un VBoxContainer !")

func _on_pressed() -> void:
	if button_box:
		if active_slot == self: 
			button_box.visible = not button_box.visible
			if not button_box.visible:
				active_slot = null
		else : 
			if active_slot != null and active_slot.button_box != null : 
				active_slot.button_box.visible = false
			button_box.visible = true
			active_slot = self
		slot_pressed.emit(indice)
