class_name Car extends PathFollow3D


@export var speed := 5.0

@onready var meshes: Node3D = $Meshes
@onready var animation_player: AnimationPlayer = $AnimationPlayer


func _ready() -> void:
	meshes.get_child(randi() % meshes.get_child_count()).show()


func _physics_process(delta: float) -> void:
	progress += speed * delta
	if progress_ratio >= 1.0:
		queue_free()


func set_speed_scale(speed_scale: float) -> void:
	animation_player.speed_scale = speed_scale
	speed *= speed_scale


func stop() -> void:
	set_physics_process(false)


func restart() -> void:
	set_physics_process(true)
