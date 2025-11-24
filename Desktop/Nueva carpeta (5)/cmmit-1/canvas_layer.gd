extends CanvasLayer

@onready var timer = $Timer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$TextureProgressBar.tint_under = Color(1,1,1,0.5)
	timer.timeout.connect(_on_timer_timeout)

func _on_timer_timeout():
	$TextureProgressBar.value += 1
