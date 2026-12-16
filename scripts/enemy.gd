extends CharacterBody2D

@onready var target = $"../Player"
var speed = 50
var alive = true


func _physics_process(delta: float) -> void:
	if alive:
		$Sprite2D.play("walk")
	else:
		$Sprite2D.play("death")
	var direction = (target.position-position).normalized()
	velocity = direction * speed
	look_at(target.position)
	move_and_slide()
