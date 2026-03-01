class_name DragButton extends SingleSelectButton


@export var property_path := ^""
@export var max_range := 100.0
@export var min_range := -100.0
@export var control_sensitivity := 10.0
@export var reset_speed := 10.0
@export var reset_stop_hardness := 1.0

var old_value := INF
var drag_start := INF


func _process(delta: float) -> void:
	if old_value != INF and drag_start != INF:
		var target := old_value + (_get_drag() - drag_start)
		target = clampf(target, min_range, max_range)
		set_indexed(property_path, lerpf(get_indexed(property_path), target, control_sensitivity * delta))
	else:
		var lerp_speed := minf(reset_speed / absf(get_indexed(property_path)), reset_stop_hardness)
		set_indexed(property_path, lerpf(get_indexed(property_path), 0.0, lerp_speed * delta))


func _get_drag() -> float:
	return get_global_mouse_position().y


func _on_button_up() -> void:
	super()
	old_value = INF
	drag_start = INF


func _on_button_down() -> void:
	super()
	old_value = get_indexed(property_path)
	drag_start = _get_drag()
