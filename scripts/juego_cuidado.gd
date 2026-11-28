extends Node2D

#variables minijuego
@onready var jugador = $Control/Jugador
@onready var barra_minijuego = $Control/CanvasLayer/Minijuego
@onready var animacion_tecla_e = $AnimatedSprite2D
@export var subida_por_toque: float = 12.0      # Cuánto sube cada vez que aprietas la tecla
@export var velocidad_bajada: float = 25.0      # Cuánto baja por segundo si no haces nada
var activo_minijuego: bool = true
var minijuego_terminado: bool = false
var estilo_relleno_minijuego : StyleBoxFlat

# variables de barra de tiempo
@onready var barra_tiempo = $Control/CanvasLayer/Tiempo
var tiempo_total = 5.0
var tiempo_restante
var estilo_relleno_tiempo : StyleBoxFlat

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Barra de tiempo
	tiempo_restante = tiempo_total
	barra_tiempo.max_value = tiempo_total
	barra_tiempo.value = tiempo_total
	# Obtenemos el StyleBoxFlat de las barras
	estilo_relleno_tiempo = barra_tiempo.get_theme_stylebox("fill")
	estilo_relleno_minijuego = barra_minijuego.get_theme_stylebox("fill")
	#color de barra minijuego
	estilo_relleno_minijuego.bg_color = Color.ROYAL_BLUE

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#Barra de tiempo
	if tiempo_restante > 0:
		tiempo_restante -= delta
		barra_tiempo.value = tiempo_restante
		actualizar_color_tiempo()
	else:
		tiempo_restante = 0
		barra_tiempo.value = 0
		print("¡Se acabó el tiempo!")
	
	#Minijuego
	if activo_minijuego == true:
		if Input.is_action_just_pressed("ui_e"):
			barra_minijuego.value += subida_por_toque
		elif barra_minijuego.value > 0:
			barra_minijuego.value -= velocidad_bajada * delta
		if barra_minijuego.value >= barra_minijuego.max_value:
			barra_minijuego.value = barra_minijuego.max_value
			activo_minijuego = false
			barra_minijuego.visible = false
			minijuego_terminado = true
			barra_minijuego.value = 0
			animacion_tecla_e.visible = false
			animacion_tecla_e.stop()
			jugador.se_mueve = true
		print(barra_minijuego.value)

func actualizar_color_tiempo():
	if estilo_relleno_tiempo == null:
		return
		
	var porcentaje = tiempo_restante / tiempo_total
	
	if porcentaje > 0.5:
		estilo_relleno_tiempo.bg_color = Color.GREEN # Más del 50%: Verde
	elif porcentaje > 0.25:
		estilo_relleno_tiempo.bg_color = Color.YELLOW # Entre 50% y 25%: Amarillo
	else:
		estilo_relleno_tiempo.bg_color = Color.RED # Menos del 25%: Rojo

func activar_minijuego():
	jugador.se_mueve = false
	activo_minijuego = true
	barra_minijuego.visible = true
	animacion_tecla_e.visible = true
	animacion_tecla_e.play("tecla_e_presionada")
	pass
