extends Button

var menu_opciones = preload("res://menu_opciones.tscn")

func _ready():
	pressed.connect(_jugar)

func _jugar():
	# 1. Obtener el nodo CONTROL (el contenedor del juego)
	var control = get_tree().get_first_node_in_group("juego")

	# 2. Instanciar mundo
	var opciones = menu_opciones.instantiate()

	# 3. Agregar mundo dentro del nodo Control
	control.add_child(opciones)

	# 4. Eliminar la escena main_menu (su nodo raíz)
	get_parent().queue_free()
