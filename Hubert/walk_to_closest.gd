extends ActionLeaf

func tick(actor: Node, blackboard: Blackboard) -> int:
	var stockpiles = blackboard.get_value("stockpiles")
	var closet_stockpile
	
	for stockpile in stockpiles:
		if is_instance_valid(actor.hold_item):
			if stockpile.full != true:
				if stockpile.resource_type_stored == actor.hold_item.type or stockpile.resource_type_stored == null:
					if closet_stockpile:
						if actor.global_position.distance_to(stockpile.global_position) <  actor.global_position.distance_to(closet_stockpile.global_position):
							closet_stockpile = stockpile
					else:
						closet_stockpile = stockpile
				else:
					return FAILURE
	
	if closet_stockpile == null:
		return FAILURE
	
	actor.work_target = closet_stockpile
	actor.navigation_agent_2d.target_position = closet_stockpile.global_position
	blackboard.set_value("target_stockpile", closet_stockpile)
	return SUCCESS
