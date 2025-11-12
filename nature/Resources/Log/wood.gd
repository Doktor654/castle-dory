extends NatureResource


func turn_off_collision():
	%PickupArea.set_deferred("monitorable", false)
	%PickupArea.set_deferred("monitoring", false)
func turn_on_collision():
	%PickupArea.set_deferred("monitorable", true)
	%PickupArea.set_deferred("monitoring", true)


func _on_thrown() -> void:
	print("Called")
	await get_tree().create_timer(1).timeout
	turn_on_collision()
