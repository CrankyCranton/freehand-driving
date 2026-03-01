class_name Level extends Node3D


@onready var floor_mesh: MeshInstance3D = %FloorMesh
@onready var respawn_button: TextureButton = %RespawnButton
@onready var player_car: PlayerCar = $PlayerCar
@onready var animation_player: AnimationPlayer = %AnimationPlayer
@onready var pause_menu: PauseMenu = $PauseMenu
@onready var music: AudioStreamPlayer = $Music
@onready var win_tune: AudioStreamPlayer = $WinTune
@onready var time: Label = %Time


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED
	floor_mesh.show()


func win() -> void:
	pause_menu.process_mode = Node.PROCESS_MODE_DISABLED
	player_car.disable()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	animation_player.play(&"show_win_screen")
	time.text = "Time:\n" + player_car.get_time()
	player_car.hide_time()
	music.volume_linear = 0.0
	win_tune.play()
	await win_tune.finished
	create_tween().tween_property(music, ^"volume_linear", 1.0, 3.0)


func _on_car_vehicle_body_crashed() -> void:
	animation_player.play(&"show_respawn")

func _on_respawn_button_pressed() -> void:
	animation_player.play(&"hide_respawn")
	player_car.respawn()


func _on_win_zone_body_entered(_body: Node3D) -> void:
	win()


func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()
