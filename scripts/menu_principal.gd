extends Control
@onready var audio_boton = $AudioBoton

func _on_button_2_pressed() -> void:
	audio_boton.play()
	await get_tree().create_timer(0.5).timeout
	get_tree().quit()


func _on_button_pressed() -> void:
	audio_boton.play()
	await get_tree().create_timer(0.5).timeout
	get_parent().get_parent().cargar_juego("res://pantalla_insructivo.tscn")
