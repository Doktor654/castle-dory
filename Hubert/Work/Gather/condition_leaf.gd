extends ConditionLeaf

func tick(actor: Node, blackboard: Blackboard) -> int:
	
	if actor.current_work != "Gather":
		return FAILURE
		
	return SUCCESS
