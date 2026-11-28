extends Node2D

@onready var contenedor = $JuegoActual
var juego_actual : Node = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cargar_juego("res://juego_cuidado.tscn")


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
	juego_actual.amueblar_habitacion()
