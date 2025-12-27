#InventoryManager.gd
extends Node

signal inventory_changed

var stacks : Array [ItemData] = []

func add_item(item : ItemData) -> bool :
	var remaining : int = item.quantity
	for stack in stacks : 
		if stack.item_identifier == item.item_identifier and stack.quantity < stack.max_stack:
			#On récupere le nombre a ajouter sans dépasser le max du stock. 
			var space : int = stack.max_stack - stack.quantity
			var to_add : int = min(remaining, space)
			stack.quantity += to_add
			remaining -= to_add
			if remaining == 0 :
				inventory_changed.emit()
				return true
	while remaining > 0 : 
		var new_stack : ItemData = item.duplicate()
		new_stack.quantity = min (item.max_stack, remaining)
		remaining -= new_stack.quantity
		stacks.append(new_stack)
	inventory_changed.emit()
	return true 

func remove_item(item : ItemData, amount : int) -> bool : 
	var remaining : int = amount
	for indice in range(stacks.size() - 1, -1, -1) : 
		if stacks[indice].item_identifier == item.item_identifier : 
			if stacks[indice].quantity <= remaining : 
				remaining -= stacks[indice].quantity
				stacks.remove_at(indice)
			else : 
				stacks[indice].quantity -= remaining
				remaining = 0 
			if remaining == 0 : 
				inventory_changed.emit()
				return true
	return false

func remove_item_from_index(index : int) -> bool : 
	print(index)
	if stacks.size() == 0 :
		return false
	if (index >= stacks.size()):
		return false
	if stacks[index].quantity > 0 : 
		stacks[index].quantity -= 1
		if stacks[index].quantity == 0 : 
			stacks.remove_at(index)
		inventory_changed.emit()
		return true
	return false 
