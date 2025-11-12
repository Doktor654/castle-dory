extends ConditionLeaf

func tick(actor: Node, blackboard: Blackboard) -> int:
	var target_pos = blackboard.get_value("position")
	var tree = blackboard.get_value("tree")
	

	if !actor.global_position.distance_to(target_pos) < 3:
		#print("Distans : ", actor.global_position.distance_to(target_pos))
		return FAILURE
	
	actor.velocity = Vector2.ZERO
	return SUCCESS
