extends Button




func _ready():
	pressed.connect(_huir)
func _input(event):
	if event is InputEventKey:
		if event.pressed and event.keycode == KEY_B:
			print("escapando")
			_huir()
func _huir():
	var mundo = get_tree().get_first_node_in_group("mundo")
	mundo.visible = true
	
	# 4. Eliminar la escena main_menu (su nodo raíz)
	var combate = self
	while combate and combate.name != "Control":
		combate = combate.get_parent()
	if combate:
		combate.queue_free()
		var personaje = get_tree().get_first_node_in_group("Personaje")
		personaje.set_physics_process(true)
		
