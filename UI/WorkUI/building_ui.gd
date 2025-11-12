extends Control
class_name BuildingUI

var building_scenes : Dictionary = {
	"Stockpile" : preload("res://Buildings/stockpile/stockpile.tscn")
}

var currently_placing

func _ready() -> void:
	for button in $HBoxContainer.get_children():
		button.connect("mouse_entered", on_mouse_entered)
		button.connect("mouse_exited", on_mouse_exited)
		
func _input(event: InputEvent) -> void:
	if event.is_pressed() and event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_MASK_RIGHT:
			owner.placing = false

func _on_stockpile_pressed() -> void:
	owner.placing = true
	place(building_scenes["Stockpile"])

func place(building):
	var b = building.instantiate()
	b.global_position = get_global_mouse_position()
	get_tree().current_scene.get_node("%NavigationRegion2D").add_child(b)
	b.building_placed.connect(place_new.bind(building))
	
	
	
func place_new(building):
	place(building)
	

func on_mouse_entered():
	Global.mouse_inside_ui = true


func on_mouse_exited() -> void:
	Global.mouse_inside_ui = false
