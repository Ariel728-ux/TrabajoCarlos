extends CharacterBody2D

var speed: int = 4000

func _physics_process(delta: float) -> void:
	var direction1 = Input.get_axis("ui_left", "ui_right")
	var direction2 = Input.get_axis("ui_up", "ui_down")

	var direction = Vector2(direction1, direction2)

	# Evita velocidad mayor en diagonal
	if direction.length() > 0:
		direction = direction.normalized()

	velocity = direction * speed
	move_and_slide()
