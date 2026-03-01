class_name SpawnPoint extends Area3D


func _on_body_entered(body: PlayerCar) -> void:
	body.spawn_point = global_transform
