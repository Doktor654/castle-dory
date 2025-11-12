extends ActionLeaf

func tick(actor: Node, blackboard: Blackboard) -> int:
	var tree = blackboard.get_value("tree")

	
	if !is_instance_valid(tree):
		actor.has_work_pos = false
		return FAILURE
	
	# Starta animationen om den inte spelar
	if !actor.animation_player.is_playing() or actor.animation_player.is_playing() and actor.animation_player.current_animation != "Chop":
		tree.available = false
		actor.animation_player.play("Chop")
		return RUNNING
	if !actor.work_target:
		tree.available = true
		return FAILURE
	
	# Alltid returnera RUNNING så länge trädet finns
	# (Någon annan nod måste hantera när trädet försvinner)

	return SUCCESS
