class_name Jugador
extends CharacterBody2D

@onready var anim = $AnimationPlayer
const SPEED = 300.0
var se_mueve = true

func _physics_process(delta: float) -> void:
	# Obtiene el vector de dirección (X e Y juntos)
	var input_dir := Input.get_vector("ui_a", "ui_d", "ui_w", "ui_s")
	
	if se_mueve == true:
		# Si hay alguna tecla presionada (el vector no es cero)
		if input_dir != Vector2.ZERO:
			velocity = input_dir * SPEED
			animar_caminata(input_dir)
		else:
			# Frena suavemente en ambos ejes (X e Y)
			velocity = velocity.move_toward(Vector2.ZERO, SPEED)
	else:
		velocity = Vector2.ZERO
	move_and_slide()

func animar_caminata(dir):
	if abs(dir.x) > abs(dir.y):
		if dir.x > 0:
			anim.play("caminar_derecha")
		else:
			anim.play("caminar_izquierda")
	else:
		if dir.y > 0:
			anim.play("caminar_de_frente")
		else:
			anim.play("caminar_atras")

	
