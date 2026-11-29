extends Control

@onready var label = $CanvasLayer/Label
@onready var boton = $CanvasLayer/Button
var veces_boton = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	veces_boton = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_button_down() -> void:
	veces_boton += 1
	if veces_boton == 1:
		boton.text = "Jugar"
		label.text = "
🎮 Controles

• W, A, S, D (o Flechas): Mover a Debbie por la habitación.
• E (Interactuar): Acércate a cada estación y presiona E para empezar 
la tarea.
• Presionar E repetidamente: Cuando aparezca la barra de acción,
 ¡toca la tecla E lo más rápido que puedas para llenarla antes de que baje!"
	elif veces_boton == 2:
		get_parent().get_parent().cargar_juego("res://juego_cuidado.tscn")
	print(veces_boton)
