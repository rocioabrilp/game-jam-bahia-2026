extends Node2D

var cangrejo_cerca = false
var tarea_completada = false
var tarea_activada = false
@export var id_tarea: String
@onready var tilde = $Tilde
@onready var audio_tarea_iniciar = $AudioTareaIniciar
@onready var audio_tarea_finalizar = $AudioTareaFinalizar

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Jugador": 
		cangrejo_cerca = true

func _process(delta: float) -> void:
	if cangrejo_cerca and Input.is_action_just_pressed("ui_e") and !tarea_activada and !tarea_completada:
		audio_tarea_iniciar.play()
		var juego_actual = get_parent()
		if juego_actual != null and !juego_actual.activo_minijuego and  juego_actual.puede_iniciar_minijuego:
			juego_actual.activar_minijuego(id_tarea)


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "Jugador": 
		cangrejo_cerca = false
