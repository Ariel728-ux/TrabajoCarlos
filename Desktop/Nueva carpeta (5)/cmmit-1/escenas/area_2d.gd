extends Area2D
var combat_scene = preload("res://Combate.tscn")
func _ready():
	self.body_entered.connect(_on_body_entered)
	self.area_entered.connect(_on_area_entered)

func _on_body_entered(body: Node2D) -> void:
	print("--------------------------------")
	print("Entró:", body.name)
	print("Tipo:", body.get_class())
	print("Grupos:", body.get_groups())
	print("Layer:", body.collision_layer)
	print("Mask:", body.collision_mask)
	if body.is_in_group("Personaje"):
		print("Empieza la pela:", body.name)
		_start_combat()
		var personaje = get_tree().get_first_node_in_group("Personaje")
		personaje.set_physics_process(false)
		
func _on_area_entered(area: Area2D) -> void:
	print("Entró un área:", area.name)
func _start_combat():
	# 1. Obtener el nodo CONTROL (el contenedor del juego)
	var control = get_tree().get_first_node_in_group("juego")
	
	# 2. Instanciar mundo
	var combate = combat_scene.instantiate()
	var mundo = get_tree().get_first_node_in_group("mundo")
	mundo.visible = false
	# 3. Agregar mundo dentro del nodo Control
	control.add_child(combate)

	# 4. Eliminar la escena main_menu (su nodo raíz)
	
