extends VehicleBody3D


signal crashed

const BRAKE_RELAX_MARGIN := 0.1

# X is the car's current MPH, Y is the engine force to apply
@export var speed_curve: Curve
@export var steer_speed := 5.0
@export var max_steer := 30.0
@export var brake_power := 0.08

@onready var mass_center: Marker3D = $MassCenter


func _ready() -> void:
	center_of_mass = mass_center.position


func _physics_process(delta: float) -> void:
	var throttle := Input.get_axis(&"ui_down", &"ui_up")
	engine_force = mass * throttle * speed_curve.sample(throttle * absf(get_mph()))
	var target_steer := Input.get_axis(&"ui_right", &"ui_left") * deg_to_rad(max_steer)
	steering = lerpf(steering, target_steer, steer_speed * delta)
	var braking := linear_velocity.length() > BRAKE_RELAX_MARGIN
	brake = Input.get_action_strength(&"ui_accept") * brake_power * mass * float(braking)


func get_mph() -> float:
	var avg_mph := 0.0
	var wheels := 0
	for child in get_children():
		if child is VehicleWheel3D:
			wheels += 1
			const M_IN_ML := 1609.344
			const MIN_IN_HR := 60.0
			var c: float = TAU * child.wheel_radius
			avg_mph += child.get_rpm() * c / M_IN_ML * MIN_IN_HR
	return avg_mph / wheels


func crash() -> void:
	freeze = true
	crashed.emit()
