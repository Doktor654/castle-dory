extends ActionLeaf

func tick(actor: Node, blackboard: Blackboard) -> int:
	var work_place = actor.work_place
	var work_place_area = work_place.find_child("Area2D")
	
	var available_resource : Array
	
	var items = work_place_area.get_overlapping_bodies()
	
	actor.want_to_pickup = false
	
	for i in items:
		if i.is_in_group("Tree"):
			available_resource.append(i)
	
	if available_resource.is_empty():
		return FAILURE
			
			
	blackboard.set_value("trees", available_resource)
	return SUCCESS
