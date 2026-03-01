class_name SingleSelectButton extends BaseButton



func _ready() -> void:
	add_to_group(&"single_select_buttons")
	focus_mode = Control.FOCUS_NONE
	button_down.connect(_on_button_down)
	button_up.connect(_on_button_up)


func _on_button_down() -> void:
	for b: SingleSelectButton in get_tree().get_nodes_in_group(&"single_select_buttons"):
		b.disabled = b != self


func _on_button_up() -> void:
	for b: SingleSelectButton in get_tree().get_nodes_in_group(&"single_select_buttons"):
		b.disabled = false
