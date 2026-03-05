class_name PlayerCar extends VehicleBody3D


signal crashed

# X is the car's current MPH, Y is the engine force to apply
@export var speed_curve: Curve
@export var steer_speed := 5.0
@export var max_steer := 45.0
@export var brake_power := 0.1

var current_time := 0.0

@onready var mass_center: Marker3D = $MassCenter
@onready var steering_wheel: SteeringWheel = %SteeringWheel
@onready var gas_pedal: GasPedal = %GasPedal
@onready var brakes: Brakes = %Brakes
@onready var camera: Camera = $Camera
@onready var engine_sound: AudioStreamPlayer = $EngineSound
@onready var crash_sound: AudioStreamPlayer = $CrashSound
@onready var spawn_point := global_transform
@onready var time: Label = %Time


func _ready() -> void:
	max_steer = deg_to_rad(max_steer)
	center_of_mass = mass_center.position


func _process(delta: float) -> void:
	#if Input.is_action_pressed(&"ui_end"):
		#Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	current_time += delta
	time.text = "Time: " + get_time()


func _physics_process(_delta: float) -> void:
	var pedal_to_the_metal := gas_pedal.button_pressed
	var throttle := remap(gas_pedal.position.y, gas_pedal.min_range, gas_pedal.max_range, 0.0, 1.0) \
			* float(pedal_to_the_metal)
	var mph := absf(get_mph())
	engine_force = throttle * speed_curve.sample(throttle * mph) * mass

	steering = remap(steering_wheel.rotation, steering_wheel.min_range, steering_wheel.max_range,
			max_steer, -max_steer)

	const BRAKE_RELAX_MARGIN := 0.1
	var relaxing := linear_velocity.length() > BRAKE_RELAX_MARGIN
	var braking := remap(brakes.position.y, brakes.min_range, brakes.max_range, 0.0, 1.0)
	brake = braking * brake_power * mass * float(relaxing)

	engine_sound.pitch_scale = remap(clampf(mph, 0.0, 40.0), 0.0, 40.0, 1.0, 5.0)
	engine_sound.volume_db = remap(mph, 0.0, 20.0, 0.0, 1.0)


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
	disable()
	crash_sound.play()
	camera.shake()
	crashed.emit()


func disable() -> void:
	set_physics_process(false)
	freeze = true
	for car_path: CarPath in get_tree().get_nodes_in_group(&"car_paths"):
		car_path.stop()
	engine_sound.pitch_scale = 1.0
	engine_sound.volume_db = 0.0


func respawn() -> void:
	linear_velocity = Vector3.ZERO
	angular_velocity = Vector3.ZERO
	PhysicsServer3D.body_set_state(get_rid(), PhysicsServer3D.BODY_STATE_TRANSFORM, spawn_point)

	freeze = false
	set_physics_process(true)
	camera.stop_shake()
	for car_path: CarPath in get_tree().get_nodes_in_group(&"car_paths"):
		car_path.restart()


func get_time() -> String:
	var mseconds := int(current_time * 1000.0)
	var fract := "%02d" % (mseconds % 1000)
	fract = fract.left(2)
	return "%02d:%02d.%s" % [floori(current_time / 60.0), int(current_time) % 60, fract]


func hide_time() -> void:
	time.hide()
