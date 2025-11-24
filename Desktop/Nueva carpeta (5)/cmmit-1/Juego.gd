extends Control

var menu = preload("res://escenas/main_menu.tscn")

# Called when the node enters the scene tree for the first time.
func _ready():
	# Instanciamos la escena
	$AudioStreamPlayer.play()
	var i = menu.instantiate()
	add_child(i)
