extends Node


var click_sound := AudioStreamPlayer.new()
# TODO Move to a save script
var render_scale := 1.0
var fullscreen := false


func _ready() -> void:
	add_child(click_sound)
	process_mode = Node.PROCESS_MODE_ALWAYS


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var image: CompressedTexture2D = load("uid://dl2pmwghlx02s" if event.pressed \
				else "uid://7ieirx1mh5n7")
		DisplayServer.cursor_set_custom_image(image, DisplayServer.CURSOR_ARROW,
				image.get_size() / 2.0)

		click_sound.stream = load("uid://biygv3r8jpyo0" if event.pressed else "uid://cr8bl2yh54wai")
		click_sound.play()
