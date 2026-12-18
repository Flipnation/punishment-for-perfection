extends Area2D

@export var speed = 20
@export var damage = 40

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var direction = Vector2.RIGHT.rotated(rotation) # current direction bullet is pointed
	position += direction * speed * delta #time dependent not frame dependent

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage"):
		body.take_damage(damage, global_position)


func _on_screen_exited() -> void:
	queue_free()
