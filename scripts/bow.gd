extends Area2D

var target_enemy : CharacterBody2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if target_enemy != null:
		look_at(target_enemy.global_position)


func shoot(source, target, scene_tree, arrow_node, damage, speed, total_distance):
	target_enemy = target
	look_at(target.global_position)
	var new_arrow = arrow_node.instantiate()
	new_arrow.damage = damage
	new_arrow.speed = speed
	new_arrow.total_distance = total_distance
	new_arrow.global_position = %ShootingPoint.global_position
	new_arrow.global_rotation = %ShootingPoint.global_rotation
	%ShootingPoint.add_child(new_arrow)
