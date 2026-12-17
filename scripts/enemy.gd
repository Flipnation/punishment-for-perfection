extends CharacterBody2D

@onready var target = $"../Player"
@onready var speed = 50
@onready var damage = 10
@onready var health = 100 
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


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("weapon"):
		if "damage" in area:
			health -= area.damage
			print("health:",health)
			if health <= 0:
				alive = false
