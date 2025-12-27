#GrainePatatePickUp.gd
extends Area2D
 
@export var item: ItemData
 
func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	# Assuming your player is in the "player" group.
	if body.is_in_group("player"):
		item.quantity = randi_range(1,item.quantity+1)
		if InventoryManager.add_item(item) : 
			queue_free() # The item disappears after being picked up.
