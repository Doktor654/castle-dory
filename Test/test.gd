extends Node2D

func _ready() -> void:
	%NavigationRegion2D.bake_navigation_polygon()

func bake(UpdateNode, remove : bool):
	if remove:
		UpdateNode.queue_free()
		
	print("Update")
	await get_tree().create_timer(0.1).timeout
	%NavigationRegion2D.bake_navigation_polygon()

func add_rock_test():
	var dup_item = $NavigationRegion2D/StaticBody2D.duplicate()
	dup_item.global_position = Vector2(randi_range(500, 600), randi_range(200, 450))
	
	%NavigationRegion2D.add_child(dup_item)
	
func _unhandled_input(event: InputEvent) -> void:
	#if event.is_pressed() and Input.is_action_just_pressed("ui_accept"):
		#add_rock_test()
		
		#%NavigationRegion2D.bake_navigation_polygon()
	pass
