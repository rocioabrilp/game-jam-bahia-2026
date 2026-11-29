extends Control


func _on_button_2_pressed() -> void:
	get_tree().quit()


func _on_button_pressed() -> void:
	get_parent().get_parent().cargar_juego("res://pantalla_insructivo.tscn")
