extends CanvasLayer

@onready var grid_container = $Background/GridContainer
@onready var button_container = $Background/VBoxContainer
 
func _ready():
	InventoryManager.inventory_changed.connect(update_ui)
	InputKeyboard.inventory_toggled.connect(toggle_inventory)
	visible = false
	update_ui()
	
	
func update_ui():
	var slots = grid_container.get_children()
	var inventory_items = InventoryManager.stacks
 
	for i in range(slots.size()):
		var slot = slots[i]
		if i < inventory_items.size():
			var item = inventory_items[i]
			slot.get_node("Icon").texture = item.texture
			slot.get_node("Icon").get_node("Quantity").text = str(item.quantity)
		else:
			slot.get_node("Icon").texture = null
			slot.get_node("Icon").get_node("Quantity").text = ""
			
func toggle_inventory():
	visible = not visible
	button_container.visible = false
