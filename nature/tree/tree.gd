extends StaticBody2D
class_name OakTree

var available := true

@export var hp = 100
@export var resource_type : PackedScene

func _ready() -> void:
	pass

func spawn_resources():
	var spawn_pos = global_position
	
	var amount = randi_range(3, 7)
	
	for r in amount:
		r = resource_type.instantiate()
		r.global_position = spawn_pos
		get_tree().current_scene.get_node("%Resources").add_child(r)

func remove_tree():
	$CollisionPolygon2D.queue_free()
	print("Remove")
	get_tree().current_scene.bake(self, true)


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "chopped":
		remove_tree()

func take_hp(dmg):
	hp -= dmg
	check_hp()
	
func check_hp():
	if hp > 0:
		return
	
	elif hp <= 0:
		%AnimationPlayer.play("chopped")
