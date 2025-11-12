extends BuildingBase

var can_store_items : bool = false

var resources : Dictionary

var resource_type_stored = null

var resources_stored : int
var max_to_be_stored : int = 10

var resource_scene

var full : bool = false

var huberts_inside : Array

func _on_building_placed() -> void:
	%Sprite2D.modulate = Color(0.502, 1.0, 1.0)
	Global.buildings_to_be_built.append(self)
	print(Global.buildings_to_be_built)
	check_resources()
	#$Sprite2D.frame = 1
	placed = true

##THIS IS EXAMPLE FOR ADDING RESOURCES
#func _unhandled_input(event: InputEvent) -> void:
	#if event.is_pressed() and Input.is_action_just_pressed("ui_accept"):
		#resources_added_to_build["Wood"] += 1
		#check_resources()

func add_resource_to_blueprint(resourcer):
	resources_added_to_build[resourcer.hold_item.type] += 1
	resourcer.remove_item()
	check_resources()

func add_resource_to_stockpile(resourcer):
	if is_instance_valid(resourcer.hold_item):
		if resource_type_stored == null:
			resource_type_stored = resourcer.hold_item.type
			resource_scene = resourcer.hold_item
			print("Resource scene %s " % resource_scene)

		if resourcer.hold_item.type == resource_type_stored:
			if resources_stored < max_to_be_stored:
				resources_stored += 1
				resourcer.remove_item()

func _on_building_built() -> void:
	add_to_group("Stockpile")
	%Sprite2D.modulate = Color(1, 1, 1, 1)
	$Sprite2D.frame = 1
	built = true
	can_store_items = true
	$CollisionShape2D.disabled = false
	get_tree().current_scene.bake(self, false)


func _on_add_resource_area_body_entered(body: Node2D) -> void:
	huberts_inside.append(body)
func _on_add_resource_area_body_exited(body: Node2D) -> void:
	if body in huberts_inside:
		huberts_inside.erase(body)
	
func check_amount_and_type():
	if resource_type_stored != null:
		if resource_type_stored == "Wood":
			if resources_stored > 0 and resources_stored < 3:
				%Sprite2D.frame = 4
			elif resources_stored >=3 and resources_stored < 6:
				%Sprite2D.frame = 5
			elif resources_stored >= 6 and resources_stored != 10:
				%Sprite2D.frame = 6
			elif resources_stored == max_to_be_stored:
				%Sprite2D.frame = 7
				full = true
				


func _on_request_timer_timeout() -> void:
	if huberts_inside.is_empty():
		return
		
	for body in huberts_inside:
		if placed:
			if !built:
				if body.is_in_group("selectable_unit"):
					if body.holding_item:
						for key in resources_added_to_build.keys():
							var k = Resources_for_building.get(key)
							if body.hold_item.type == key:
								body.request(self, add_resource_to_blueprint(body))
								
								#if question == false: break
								
								#add_resource_to_blueprint(body)
			elif built:
				if body.is_in_group("selectable_unit"):
					if body.holding_item:
						body.request(self, add_resource_to_stockpile(body))
						check_amount_and_type()
