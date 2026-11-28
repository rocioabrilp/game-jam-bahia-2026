extends Node2D
var cangrejo_cerca = false

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			print("¡Hiciste clic en el teléfono!")


func _on_area_2d_body_entered(body: Node2D) -> void:
	print("¡El cangrejo está cerca del teléfono!")
	cangrejo_cerca = true
func _process(delta: float) -> void:
	if cangrejo_cerca and Input.is_action_just_pressed("interactuar"):
		print("¡Presionaste la tecla E!")


func _on_area_2d_body_exited(body: Node2D) -> void:
	cangrejo_cerca = false
