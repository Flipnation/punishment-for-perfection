extends CharacterBody2D

@onready var target = $"../Player"
@onready var speed = 50
@onready var damage = 10
@onready var health = 100 
var alive = true

func _ready() -> void:
	$NavigationAgent2D.path_desired_distance = 4
	$NavigationAgent2D.target_desired_distance = 4

func _physics_process(delta: float) -> void:
	if !alive:
		return
	$Sprite2D.play("walk")
	if $NavigationAgent2D.is_navigation_finished():
		return
	var next_pos: Vector2 = $NavigationAgent2D.get_next_path_position()
	var direction: Vector2 = global_position.direction_to(next_pos)
	$Sprite2D.flip_h = direction.x < 0
	$NavigationAgent2D.set_velocity(direction * speed)

func take_damage(damage: int):
	if !alive:
		return
	health -= damage
	%ProgressBar.value = health
	if health <= 0:
		alive = false
		velocity = Vector2.ZERO
		$Sprite2D.play("death")
		$"Recalc Timer".stop()
		var exp = preload("res://Scenes/exp.tscn").instantiate()
		exp.global_position = global_position
		add_sibling(exp)
		queue_free()

func recalc_path():
	$NavigationAgent2D.target_position = target.global_position
	var nav = $NavigationAgent2D
func _on_navigation_agent_2d_velocity_computed(safe_velocity: Vector2) -> void:
	velocity = safe_velocity
	move_and_slide()


func _on_recalc_timer_timeout() -> void:
	recalc_path()


func _on_sprite_2d_animation_finished() -> void:
	if !alive:
		print("dead")
		queue_free()
