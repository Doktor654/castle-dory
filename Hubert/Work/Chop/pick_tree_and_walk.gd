extends ActionLeaf

func tick(actor: Node, blackboard: Blackboard) -> int:
	var trees = blackboard.get_value("trees")
	
	if actor.has_work_pos:
		return SUCCESS
	
	if not trees or trees.size() == 0:
		return FAILURE
	
	# Hitta närmast tillgänglig träd
	var closest_resource = null
	var closest_distance = INF
	
	for t in trees:
		# Validera trädet först
		if not is_instance_valid(t):
			continue
		
		if not t.available:
			print("%s inte available" % t)
			continue  # Använd continue istället för erase
		
		var distance = actor.global_position.distance_to(t.global_position)
		if distance < closest_distance:
			closest_distance = distance
			closest_resource = t
	
	if closest_resource == null:
		return FAILURE
	
	# Validera WorkPos
	var stand_pos = closest_resource.find_child("WorkPos")
	if not stand_pos:
		print("Ingen WorkPos hittades på trädet")
		return FAILURE
	
	actor.has_work_pos = true
	actor.work_target = closest_resource
	closest_resource.available = false  # Markera som upptagen direkt
	
	actor.navigation_agent_2d.target_position = stand_pos.global_position
	blackboard.set_value("tree", closest_resource)
	blackboard.set_value("position", stand_pos.global_position)
	
	print("Hittat träd på position: ", stand_pos.global_position)
	return SUCCESS
