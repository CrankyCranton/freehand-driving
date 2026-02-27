class_name Car extends CharacterBody3D


@export var gravity_scale := 1.0
@export var steer_limit := 10.0
@export var engine_power := 600.0
@export var braking := 9.0
@export var friction := 2.0
@export var drag := 2.0
@export var max_reverse_speed := 3.0

var acceleration := Vector3.ZERO
var steer_angle := 0.0

@onready var front_wheels: CollisionShape3D = $FrontWheels
@onready var rear_wheels: CollisionShape3D = $RearWheels


func _physics_process(delta: float) -> void:
	if is_on_floor():
		get_input()
		apply_friction(delta)
		calculate_steering(delta)

	velocity += (acceleration + get_gravity()) * delta
	move_and_slide()


func get_input() -> void:
	var turn := Input.get_axis(&"ui_right", &"ui_left")
	steer_angle = turn * deg_to_rad(steer_limit)
	acceleration = Vector3.ZERO
	if Input.is_action_just_pressed(&"ui_up"):
		acceleration = -basis.z * engine_power



func apply_friction(delta: float) -> void:
	var friction_force := friction
	var drag_force := velocity.length() * drag
	acceleration -= velocity * (drag_force + friction_force) * delta



func calculate_steering(delta: float) -> void:
	var fw_pos := front_wheels.global_position
	var rw_pos := rear_wheels.global_position
	rw_pos += velocity * delta
	fw_pos += velocity.rotated(basis.y, steer_angle) * delta
	var new_heading := rw_pos.direction_to(fw_pos)

	var d := new_heading.dot(velocity.normalized())
	if d > 0:
		velocity = new_heading * velocity.length()
	elif d < 0:
		velocity = -new_heading * minf(velocity.length(), max_reverse_speed)
	look_at(global_position + new_heading, basis.y)
