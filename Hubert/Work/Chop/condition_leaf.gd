extends ConditionLeaf

func tick(actor: Node, blackboard: Blackboard) -> int:
	
	if actor.current_work != "ChopWood":
		return FAILURE
		
	return SUCCESS
