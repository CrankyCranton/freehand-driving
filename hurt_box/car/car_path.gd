class_name CarPath extends Path3D


@export var speed_scale := 1.0
@export var spawn_spacing := 3.0
@export var min_spawn_time := 1.0
@export var max_spawn_time := 10.0

var timer := Timer.new()


func _ready() -> void:
	init_spawn()
	init_timer()


func init_timer() -> void:
	timer.timeout.connect(_on_timer_timeout)
	add_child(timer)
	start_timer()


func init_spawn() -> void:
	var spawning := true
	var offset := 0.0
	while spawning:
		var car := add_car(offset)
		offset += car.speed * speed_scale * get_rand_spawn_time()
		if car.progress_ratio >= 1.0:
			spawning = false


func add_car(offset := 0.0) -> Car:
	var car: Car = preload("uid://bt7f38o7xtx8").instantiate()
	add_child(car)
	car.set_speed_scale(speed_scale)
	car.progress = offset
	return car


func stop() -> void:
	timer.stop()
	for child in get_children():
		if child is Car:
			child.stop()


func restart() -> void:
	start_timer()
	for child in get_children():
		if child is Car:
			child.restart()


func start_timer() -> void:
	timer.start(get_rand_spawn_time())


func get_rand_spawn_time() -> float:
	return randf_range(max_spawn_time, min_spawn_time)


func _on_timer_timeout() -> void:
	add_car()
	start_timer()
