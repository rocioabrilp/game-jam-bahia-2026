extends Node2D

# variables de barra de tiempo
@onready var barra_tiempo = $Control/CanvasLayer/ProgressBar
var tiempo_total = 5.0
var tiempo_restante
var estilo_relleno : StyleBoxFlat

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Barra de tiempo
	tiempo_restante = tiempo_total
	barra_tiempo.max_value = tiempo_total
	barra_tiempo.value = tiempo_total
	# Obtenemos el StyleBoxFlat 
	estilo_relleno = barra_tiempo.get_theme_stylebox("fill")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#Barra de tiempo
	if tiempo_restante > 0:
		tiempo_restante -= delta
		barra_tiempo.value = tiempo_restante
		actualizar_color()
	else:
		tiempo_restante = 0
		barra_tiempo.value = 0
		print("¡Se acabó el tiempo!")

func actualizar_color():
	if estilo_relleno == null:
		return
		
	var porcentaje = tiempo_restante / tiempo_total
	
	if porcentaje > 0.5:
		estilo_relleno.bg_color = Color.GREEN # Más del 50%: Verde
	elif porcentaje > 0.25:
		estilo_relleno.bg_color = Color.YELLOW # Entre 50% y 25%: Amarillo
	else:
		estilo_relleno.bg_color = Color.RED # Menos del 25%: Rojo
