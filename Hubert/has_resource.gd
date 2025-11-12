extends ConditionLeaf
func tick(actor: Node, blackboard: Blackboard) -> int:
	
	if !actor.holding_item:
		return FAILURE
		
	return SUCCESS
