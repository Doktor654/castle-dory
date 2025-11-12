extends CharacterBody2D
class_name Hubert

signal question

@export var Works := ["Gather", "WoodChop", "Mine"]

var current_work : String
var work_place
var has_work_pos : bool
var work_target

var selected

var can_pickup := true
var want_to_pickup := true
@export var holding_item := false
var hold_item
@export var dropping : bool = false

#character variables
var speed = 10.0

@onready var navigation_agent_2d: NavigationAgent2D = $NavigationAgent2D
@onready var animation_player: AnimationPlayer = %AnimationPlayer

func _ready() -> void:
	navigation_agent_2d.target_reached.connect(target_reached)

func _input(event: InputEvent) -> void:
	if selected:
		if Input.is_action_just_pressed("ui_accept"):
			if holding_item:
				%AnimationPlayer.play("ThrowItem")
		
		if event.is_pressed():
			if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT and !Global.mouse_inside_ui:
				var mouse_pos = get_global_mouse_position()
				navigation_agent_2d.target_position = mouse_pos
				if current_work:
					remove_work()

func _physics_process(delta: float) -> void:
	if animation_player.current_animation == "ThrowItem":
		velocity = Vector2.ZERO
		move_and_slide()
		return
		
	if %HoldingSpot.get_child_count() == 0 and holding_item:
		print("ingen item.")
		clear_nonexistent_item()

	if !navigation_agent_2d.is_target_reached() and navigation_agent_2d.target_position:
		var next_position = navigation_agent_2d.get_next_path_position()
		var current_position = global_position
		var direction = (next_position - current_position).normalized()
		if velocity != Vector2.ZERO:
			if !holding_item:
				%AnimationPlayer.play("walk")
			elif holding_item:
				%AnimationPlayer.play("walk_pickup")
		
		velocity = direction * speed
			
		move_and_slide()
		
		##For colliding with rigidbodies
		for i in get_slide_collision_count():
			var collision = get_slide_collision(i)
			var collider = collision.get_collider()
			
			if collider is RigidBody2D:
				# Beräkna push-riktning baserat på kollisionen
				var push_direction = collision.get_normal()
				var push_strength = 200  # Justera detta
				collider.apply_central_impulse(-push_direction * push_strength)

func target_reached():
	print("framme ", navigation_agent_2d.target_position)
	velocity = Vector2.ZERO
	if !holding_item:
		%AnimationPlayer.play("Idle")
	elif holding_item:
		%AnimationPlayer.play("Idle_pickup")
		
	


func unselect():
	selected = false
	
	%Work.hide()
	%SelectCircle.hide()
	
func select_unit():
		
		#add unit
		Global.selected_units.append(self)
		selected = true
		%SelectCircle.show()
		if current_work != '':
			%Work.show()

func pickup_item(item):
	item.turn_off_collision()
	item.available = false
	can_pickup = false
	holding_item = true
	hold_item = item
	item.reparent(%HoldingSpot)
	item.global_position = %HoldingSpot.global_position
	
	
	
func remove_item():
	if holding_item:
		hold_item.queue_free()
		hold_item = null
		can_pickup = true
		holding_item = false
		
func drop_item():
	if holding_item and hold_item:
		hold_item.reparent(get_tree().current_scene.get_node("%Resources"))
		hold_item.apply_central_impulse(Vector2.RIGHT * 250)
		hold_item.available = true
		hold_item.thrown.emit()
		hold_item = null
		want_to_pickup = true
		can_pickup = true
		#holding_item = false
##fallback if item is there but empty
func clear_nonexistent_item():
		hold_item = null
		want_to_pickup = true
		can_pickup = true
		holding_item = false
		
func _on_pickup_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("natureResource"):
		print("inside")
		if want_to_pickup and can_pickup and !holding_item:
			pickup_item(area.get_parent())
			


##WORK STUFF
func set_work(work_type, w_place, tex):
	if work_type == "ChopWood" and holding_item:
		%AnimationPlayer.play("ThrowItem")
		
		await animation_player.animation_finished
	current_work = work_type
	work_place = w_place
	%Work.show()
	%Work.texture = load(tex)

func remove_work():
	current_work = ''
	work_place = null
	if want_to_pickup == false:
		want_to_pickup = true
	
	if has_work_pos:
		has_work_pos = false
		if work_target and "available" in work_target:
			work_target.available = true
	%Work.texture = null
	%Work.hide()

#hitting resource nodes
func _on_hit_area_body_entered(body: Node2D) -> void:
	print("body : ", body)
	if body.has_method("take_hp"):
		body.take_hp(30)
		print("%s took %s dmg" % [body, 30])

func request(asker, question):
	if work_target == null:
		print_rich("[color=green][b]recieved request, accepted![/b][/color]")
		return question

	elif work_target:
		if asker != work_target:
			print("recieved request, denied!")
			print_rich("[color=red][b]recieved request, denied![/b][/color]")
			return false
			
		elif current_work != '' and asker == work_target:
			print("recieved request, accepted!")
			print_rich("[color=green][b]recieved request, accepted![/b][/color]")
			return question

		
