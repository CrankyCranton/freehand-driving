class_name PauseMenu extends CanvasLayer


var paused := false

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var fullscreen: CheckBox = %Fullscreen
@onready var render_scale: HSlider = %RenderScale


func _ready() -> void:
	fullscreen.button_pressed = Global.fullscreen
	render_scale.value = Global.render_scale


func set_paused(value: bool) -> void:
	paused = value
	get_tree().paused = paused
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if paused else Input.MOUSE_MODE_CONFINED
	animation_player.play(&"show" if paused else &"hide")


func _on_pause_button_pressed() -> void:
	set_paused(not paused)


func _on_continue_button_pressed() -> void:
	set_paused(false)


func _on_fullscreen_toggled(toggled_on: bool) -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN \
			if toggled_on else DisplayServer.WINDOW_MODE_WINDOWED)
	Global.fullscreen = toggled_on


func _on_render_scale_value_changed(value: float) -> void:
	RenderingServer.viewport_set_scaling_3d_scale(get_viewport().get_viewport_rid(), value)
	Global.render_scale = value


func _on_quit_button_pressed() -> void:
	get_tree().quit()
