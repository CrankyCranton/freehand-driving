class_name Camera extends Camera3D


@export var shakes := 10
@export var shake_interval := 0.02
@export var rng := 3.0

var tween: Tween


func _ready() -> void:
	rng = deg_to_rad(rng)


func shake(shakes_left := shakes) -> void:
	tween = create_tween()
	await tween.tween_property(self, ^"rotation",
			Vector3(get_rand(), get_rand(), get_rand()), shake_interval).finished
	shakes_left -= 1
	if shakes_left > 0:
		shake(shakes_left)


func get_rand() -> float:
	return randf_range(-rng, rng)


func stop_shake() -> void:
	if tween:
		tween.kill()
	rotation = Vector3.ZERO
