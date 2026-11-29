extends Control

@onready var fondo = $CanvasLayer/Fondo
@onready var etiqueta = $CanvasLayer/Label
@onready var boton = $CanvasLayer/Menu
@onready var audio_final_perdiste = $AudioFinalPerdiste
@onready var audio_final_ganaste = $AudioFinalGanaste
@onready var audio_boton = $AudioBoton

func _ready() -> void:
	boton.visible = false

func _on_menu_pressed() -> void:
	audio_boton.play()
	await get_tree().create_timer(0.5).timeout
	var juego_actual = get_parent()
	if juego_actual != null:
		var mundo = juego_actual.get_parent()
		if mundo != null:
			mundo.cargar_juego("res://menu_principal.tscn")

func cambiar_imagen(texture_rect: TextureRect, ruta_nueva: String) -> void:
	texture_rect.texture = load(ruta_nueva)

func final_perdiste():
	cambiar_imagen(fondo, "res://assets/fondo perdiste(640 x 360).png")
	etiqueta.text = "Perdiste"
	boton.visible = true
	audio_final_perdiste.play()

func final_ganaste():
	cambiar_imagen(fondo, "res://assets/fondo ganaste(640 x 360).png")
	etiqueta.text = "Ganaste"
	boton.visible = true
	audio_final_ganaste.play()
	
