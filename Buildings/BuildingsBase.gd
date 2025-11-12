extends Node2D
class_name BuildingBase

signal building_placed
signal building_built

enum GridSizes {
	normal_building_grid_size = 0,
	building_blocks_grid_size = 1,
	fallback_grid_size = 2
}



@export var grid_size : GridSizes = GridSizes.normal_building_grid_size

#resources to build blueprint
@export var Resources_for_building :Dictionary = {
	"Wood" : 0,
}
@export var resources_added_to_build : Dictionary = {
	"Wood" : 0
}


var used_grid_size
var placed : bool = false
var built : bool = false

@onready var grid_sizes :Dictionary = {
	GridSizes.normal_building_grid_size : Vector2(16, 16),
	GridSizes.building_blocks_grid_size : Vector2(16, 8),
	GridSizes.fallback_grid_size : Vector2(8, 8)
}

func _ready() -> void:
	used_grid_size = grid_sizes[grid_size]
	
	print(used_grid_size)
func grid_placement():
	if !placed:
		global_position = get_global_mouse_position().snapped(used_grid_size) + used_grid_size / 2

func _input(event: InputEvent) -> void:
	if !placed:
		if event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_LEFT:
				if event.is_pressed():
					building_placed.emit()
			elif event.button_index == MOUSE_BUTTON_RIGHT:
				if event.is_pressed():
					deselect()

func deselect():
	queue_free()

func _physics_process(delta: float) -> void:
	grid_placement()

func check_resources():
	var k
	var b_k
	for keys in Resources_for_building.keys():
		for b_keys in resources_added_to_build.keys():
			k = Resources_for_building.get(keys)
			b_k = resources_added_to_build.get(b_keys)
			if k != b_k:
				print("keys %s and b_keys %s" % [k, b_k])
				return false
				
	print("Same keys %s and %s" % [k, b_k])
	building_built.emit()
