extends Control

@onready var fondo = $CanvasLayer/Fondo
@onready var etiqueta = $CanvasLayer/Label
@onready var boton = $CanvasLayer/Menu

func _ready() -> void:
	boton.visible = false

func _on_menu_pressed() -> void:
	var juego_actual = get_parent()
	if juego_actual != null:
		var mundo = juego_actual.get_parent()
		if mundo != null:
			mundo.cargar_juego("res://menu
			_principal.tscn")

func cambiar_imagen(texture_rect: TextureRect, ruta_nueva: String) -> void:
	texture_rect.texture = load(ruta_nueva)

func final_perdiste():
	cambiar_imagen(fondo, "res://assets/fondo perdiste(640 x 360).png")
	etiqueta.text = "Perdiste"
	boton.visible = true

func final_ganaste():
	cambiar_imagen(fondo, "res://assets/fondo ganaste(640 x 360).png")
	etiqueta.text = "Ganaste"
	boton.visible = true
