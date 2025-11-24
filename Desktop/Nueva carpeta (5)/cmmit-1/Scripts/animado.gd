extends CharacterBody2D

const SPEED = 4000

@onready var anim := $AnimatedSprite2D
func _ready() -> void:
	add_to_group("Personaje")
func _physics_process(delta):
	# Obtener la dirección de entrada
	var input_dir = Vector2(
		Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"),
		Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	)
	
	if input_dir != Vector2.ZERO:
		input_dir = input_dir.normalized()
		velocity = input_dir * SPEED

		# Reproducir animaciones según la dirección
		if input_dir.y != 0:
			anim.play("walk")
		elif input_dir.x != 0:
			anim.play("walk")
			anim.flip_h = input_dir.x > 0  # Voltea la animación si va a la izquierda
	else:
		velocity = Vector2.ZERO
		anim.play("idle")
	
	# Mover al personaje
	move_and_slide()
