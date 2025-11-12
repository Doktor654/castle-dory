extends Node2D

var selector_rect = preload("res://selector/selector_rect.tscn")

var rect
var can_drag: bool = true
var is_dragging: bool = false
var drag_start: Vector2
var drag_end: Vector2

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.is_pressed():
			if can_drag:
				drag_start = get_global_mouse_position()
				is_dragging = true  # ← GLÖMDE DENNA!
				start_drag(drag_start)
			
			# Single click selection - bara göra om vi inte dragit
			if not is_dragging or drag_start.distance_to(get_global_mouse_position()) < 5:
				if Global.selected_units.is_empty():
					var collision = check_unit_collisions()
					if collision == null:
						return
					Global.selected_units.append(collision)
					collision.select_unit()
					return
				else:
					print("testar")
					for unit in Global.selected_units:
						unit.unselect()
					Global.selected_units.clear()
					print("Borta ", Global.selected_units)
		
		else:  # Musknappen släppt
			if is_dragging:
				drag_end = get_global_mouse_position()
				# Bara göra rect selection om vi faktiskt dragit
				if drag_start.distance_to(drag_end) > 5:
					select_units_in_area(drag_start, drag_end)
				end_drag()
				is_dragging = false
	
	if event is InputEventMouseMotion and is_dragging:
		update_rect(drag_start, get_global_mouse_position())

func start_drag(start_pos: Vector2):
	var selector_rect_instance = selector_rect.instantiate()
	var current_scene = get_tree().current_scene
	if current_scene:
		current_scene.add_child(selector_rect_instance)
		rect = selector_rect_instance
		rect.global_position = start_pos
		rect.size = Vector2.ZERO

func update_rect(start_pos: Vector2, end_pos: Vector2):
	if rect:
		# Beräkna korrekt position och storlek
		var rect_position = Vector2(
			min(start_pos.x, end_pos.x),
			min(start_pos.y, end_pos.y)
		)
		var rect_size = Vector2(
			abs(end_pos.x - start_pos.x),
			abs(end_pos.y - start_pos.y)
		)
		
		rect.global_position = rect_position
		rect.size = rect_size

func end_drag():
	if rect:
		rect.queue_free()
		rect = null

func select_units_in_area(start: Vector2, end: Vector2):
	var selection_area = Rect2(
		Vector2(min(start.x, end.x), min(start.y, end.y)),
		Vector2(abs(end.x - start.x), abs(end.y - start.y))
	)
	
	deselect_all_units()
	
	var all_units = get_tree().get_nodes_in_group("selectable_unit")
	for unit in all_units:
		if selection_area.has_point(unit.global_position):
			if unit not in Global.selected_units:
				#Global.selected_units.append(unit)
				unit.select_unit()
	
	print("Valde ", Global.selected_units.size(), " units med selection rect")

func check_unit_collisions():
	var mouse_pos = get_global_mouse_position()
	var space_state = get_world_2d().direct_space_state
	
	var query = PhysicsPointQueryParameters2D.new()
	query.position = mouse_pos
	query.collision_mask = 1
	query.collide_with_areas = true
	query.collide_with_bodies = true
	
	var results = space_state.intersect_point(query)
	
	for result in results:
		var collider = result.collider
		if collider.is_in_group("selectable_unit"):
			return collider
	return null

func deselect_all_units():
	for unit in Global.selected_units:
		unit.unselect()
	Global.selected_units.clear()
