class_name HurtBox extends Area3D


func _on_body_entered(body: PlayerCar) -> void:
	body.crash()
