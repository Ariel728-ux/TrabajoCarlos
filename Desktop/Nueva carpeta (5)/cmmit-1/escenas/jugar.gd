extends Button

var mundo_scene = preload("res://escenas/mundod.tscn")

func _ready():
	pressed.connect(_jugar)

func _jugar():
	# 1. Obtener el nodo CONTROL (el contenedor del juego)
	var control = get_tree().get_first_node_in_group("juego")

	# 2. Instanciar mundo
	var mundo = mundo_scene.instantiate()

	# 3. Agregar mundo dentro del nodo Control
	control.add_child(mundo)

	# 4. Eliminar la escena main_menu (su nodo raíz)
	var main_menu = self
	while main_menu and main_menu.name != "MainMenu":
		main_menu = main_menu.get_parent()
	if main_menu:
		main_menu.queue_free()
