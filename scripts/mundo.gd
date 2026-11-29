extends Node2D

@onready var contenedor = $JuegoActual
var juego_actual : Node = null
@onready var audio = $AudioAmbiental

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	audio.play()
	cargar_juego("res://menu_principal.tscn")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func cargar_juego(ruta : String):
	# Borrar habitación anterior
	if juego_actual:
		juego_actual.queue_free()
	
	# Instanciar la nueva
	var scene = load(ruta).instantiate()
	juego_actual = scene
	
	contenedor.add_child(scene)

func final_ganaste():
	cargar_juego("res://pantalla_final.tscn")
	juego_actual.final_ganaste()

func final_perdiste():
	cargar_juego("res://pantalla_final.tscn")
	juego_actual.final_perdiste()
