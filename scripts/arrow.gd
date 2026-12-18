extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

var travelled_distance = 0
@export var speed = 20
@export var total_distance = 16
@export var damage = 40

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var direction = Vector2.RIGHT.rotated(rotation) # current direction bullet is pointed
	position += direction * speed * delta #time dependent not frame dependent
	
	travelled_distance += speed * delta
	if travelled_distance > total_distance:
		queue_free()





func _on_body_entered(body: Node2D) -> void:
	queue_free()
	if body.has_method("take_damage"):
		body.take_damage(damage, global_position)
