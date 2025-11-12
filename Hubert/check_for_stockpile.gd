extends ConditionLeaf

func tick(actor: Node, blackboard: Blackboard) -> int:
	var stockpiles = []
	var nav_region = get_tree().current_scene.get_node("%NavigationRegion2D")
	
	for c in nav_region.get_children():
		if c.is_in_group("Stockpile"):
			stockpiles.append(c)
		
		
	if stockpiles.is_empty():
		return FAILURE
		
	blackboard.set_value("stockpiles", stockpiles)
	return SUCCESS
