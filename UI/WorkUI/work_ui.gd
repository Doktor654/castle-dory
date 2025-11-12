extends Node2D
class_name WorkUI


@export var current_work := ''
@export var Works := {
"Gather" : "res://art/icons/work/GatherIcon.png",
"ChopWood" : "res://art/icons/work/ChoppIcon.png",
"Building" : "res://art/icons/work/BuildingIcon.png"
}

var placing : bool = true

var selected : bool

var dragging : bool

func _ready() -> void:
	%Icon.self_modulate = Color(1, 1, 1,0.5)
	#current_work = "Gather"
	name = str(current_work + "_task")
	setup_type()
	setup_material()


func setup_type():
	print("Current works %s " % current_work)
	if current_work in Works:
		%Icon.texture = load(Works.get((current_work)))

func setup_material():
	var mat = %Circle.material.duplicate()
	%Circle.material = mat
	

func _on_icon_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if !selected:
			if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
				select()
		
			if event.is_pressed() and event.button_index == MOUSE_BUTTON_RIGHT:
					if !Global.selected_units.is_empty():
						print(Global.selected_units)
						for i in Global.selected_units:
							i.set_work(current_work, self, Works.get(current_work))
							print("set %s to work right now!" % i)
		
		elif selected:
			if event.button_index == MOUSE_BUTTON_LEFT:
				if event.is_pressed():
					dragging = true
				elif event.is_released():
					dragging = false
func _physics_process(delta: float) -> void:
	if dragging:
		var t = get_tree().create_tween()
		t.tween_property(self, "global_position", get_global_mouse_position(), 0.1)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			if !Global.mouse_inside_ui and selected and !placing:
				Global.mouse_inside_ui = false
				print("deselect")
				deselect()

func select():
	if Global.selected_work_ui != null and Global.selected_work_ui != self:
		Global.selected_work_ui.deselect()
	selected = true
	Global.selected_work_ui = self
	print("Selected ui ", Global.selected_work_ui)
	%Circle.show()
	if current_work == "Building":
		%BuildingUI.show()
		%Circle.hide()
	%Icon.self_modulate = Color(1, 1, 1,1 )
	var t = get_tree().create_tween()
	t.tween_property(%Icon, "scale", Vector2(1.1, 1.1), 0.1)

		
func deselect():
	selected = false
	Global.selected_work_ui = null
	if current_work == "Building":
		%BuildingUI.hide()
	%Icon.self_modulate = Color(1, 1, 1,0.5)
	Selector.can_drag = true
	var t = get_tree().create_tween()
	t.tween_property(%Icon, "scale", Vector2(1, 1), 0.2)
	%Circle.hide()
func _on_icon_mouse_entered() -> void:
	Selector.can_drag = false
	#%Icon.self_modulate = Color(1, 1, 1,1 )
	var t = get_tree().create_tween()
	t.tween_property(%Icon, "scale", Vector2(1.05, 1.05), 0.1)
	Global.mouse_inside_ui = true


func _on_icon_mouse_exited() -> void:
	##%Icon.self_modulate = Color(1, 1, 1,0.5)
	Selector.can_drag = true
	var t = get_tree().create_tween()
	t.tween_property(%Icon, "scale", Vector2(1, 1), 0.2)
	Global.mouse_inside_ui = false
