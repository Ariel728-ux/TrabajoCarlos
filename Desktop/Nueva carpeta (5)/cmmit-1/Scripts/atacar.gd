extends Button




func _ready():
	pressed.connect(_atacar)
func _input(event):
	if event is InputEventKey:
		if event.pressed and event.keycode == KEY_A:
			print("atacando")
			_atacar()
var puede_atacar = true

func _atacar():
	if not puede_atacar:
		return
	
	puede_atacar = false
	$"../AnimatedSprite2D".play("atacar")
	await get_tree().create_timer(0.5).timeout
	$"../AnimatedSprite2D".stop()
	$"../AnimatedSprite2D".frame = 0
	$"../AnimatedSprite2D".play("default")
	puede_atacar = true
