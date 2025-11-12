extends ActionLeaf

func tick(actor: Node, blackboard: Blackboard) -> int:
	var resources = blackboard.get_value("resources")
	
	#time to find nearest resource
	var closest_resource
	if !actor.holding_item:
		if resources:
			for r in resources:
				if closest_resource:
					if actor.global_position.distance_to(r.global_position) < actor.global_position.distance_to(closest_resource.global_position):
						closest_resource = r
				else:
					closest_resource = r
		else:
			return FAILURE
	else:
		return SUCCESS
	
	if closest_resource == null:
		return FAILURE
	
	#print(closest_resource)
	actor.navigation_agent_2d.target_position = closest_resource.global_position
	
	return SUCCESS
