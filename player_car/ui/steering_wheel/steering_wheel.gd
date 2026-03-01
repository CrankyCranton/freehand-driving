class_name SteeringWheel extends DragButton


var middle := Marker2D.new()


func _ready() -> void:
	super()
	add_sibling.call_deferred(middle)
	middle.global_position = global_position + size * pivot_offset_ratio
	reset_speed = deg_to_rad(reset_speed)
	max_range = deg_to_rad(max_range)
	min_range = deg_to_rad(min_range)


func _get_drag() -> float:
	var mouse := middle.get_global_mouse_position()
	mouse -= middle.global_position
	mouse.y = minf(-0.01, mouse.y)
	return mouse.angle()
