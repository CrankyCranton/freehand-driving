class_name CarPath extends Path3D


@export var speed_scale := 1.0
@export var initial_cars := 10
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
	var offsets: Array[float] = []
	for i in floori(curve.get_baked_length() / spawn_spacing):
		offsets.append(i * spawn_spacing)
	offsets.shuffle() # I need to re-learn how to shuffle manualy
	for i in initial_cars:
		add_car(offsets.pop_back())


func add_car(offset := 0.0) -> void:
	var car: Car = preload("uid://bt7f38o7xtx8").instantiate()
	add_child(car)
	car.set_speed_scale(speed_scale)
	car.progress = offset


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
	timer.start(randf_range(max_spawn_time, min_spawn_time))


func _on_timer_timeout() -> void:
	add_car()
	start_timer()
