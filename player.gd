extends Area2D
@export var speed: float = 400
@onready var screen_size = get_viewport_rect().size

signal hit

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	position += direction * speed * delta
	position = position.clamp(Vector2.ZERO, screen_size)

func on_hit(body: Node2D):
	hit.emit()
	queue_free()