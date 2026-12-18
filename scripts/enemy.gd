extends CharacterBody2D

@export var player_reference: CharacterBody2D
@onready var target = $"../Player"
@onready var speed = 50
@onready var damage = 10
@onready var health = 100 
@onready var knockback: Vector2 = Vector2.ZERO
@onready var knockback_timer: float = 0.0
var seperation : float
var alive = true
var elite = false
var exp = preload("res://Scenes/exp.tscn").instantiate()
var dmg_popup = preload("res://Scenes/damage.tscn")

func _ready() -> void:
	player_reference = $"../Player"
	$NavigationAgent2D.path_desired_distance = 4
	$NavigationAgent2D.target_desired_distance = 4
	$Sprite2D.play("walk")

func _physics_process(delta: float) -> void:
	check_separation(delta)
	if !alive:
		return
	if $NavigationAgent2D.is_navigation_finished():
		return
	if knockback_timer > 0.0:
		velocity = knockback
		knockback_timer -= delta
		if knockback_timer <= 0.0:
			knockback = Vector2.ZERO
		move_and_slide()
	else:
		var next_pos: Vector2 = $NavigationAgent2D.get_next_path_position()
		var direction: Vector2 = global_position.direction_to(next_pos)
		$Sprite2D.flip_h = direction.x < 0
		if direction.x < 0:
			rotation_degrees = -6
		else:
			rotation_degrees = 6
		$NavigationAgent2D.set_velocity(direction * speed)

func check_separation(delta):
	seperation = (player_reference.position - position).length()
	if seperation >= 500 and not elite:
		queue_free()
	
	if seperation < player_reference.nearest_enemy_distance:
		player_reference.nearest_enemy = self

func take_damage(damage: int, damage_pos: Vector2):
	damage_popup(damage)
	if !alive:
		return
	health -= damage
	%ProgressBar.value = health
	var tween = get_tree().create_tween()
	tween.tween_property($Sprite2D, "modulate", Color(3, 0.25, 0.25), 0.2)
	tween.chain().tween_property($Sprite2D, "modulate", Color(1, 1, 1), 0.2)
	%sfx_hit.play()
	var knockback_direction = (global_position - damage_pos).normalized()
	apply_knockback(knockback_direction, 150.0, 0.12)
	
	if health <= 0:
		alive = false
		velocity = Vector2.ZERO
		$Sprite2D.play("death")
		$"Recalc Timer".stop()
		exp.global_position = global_position
		add_sibling(exp)
		queue_free()

func damage_popup(amount):
	var popup = dmg_popup.instantiate()
	popup.text = str(amount)
	popup.position = position + Vector2(-50, -25)
	get_tree().current_scene.add_child(popup)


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

func apply_knockback(direction: Vector2, force: float, knockback_duration: float) -> void:
	knockback = direction * force
	knockback_timer = knockback_duration
