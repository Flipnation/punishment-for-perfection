extends CharacterBody2D

signal death

@export var speed = 3
@export var health = 100.0
@export var defense = 2
@export var exp = 0
@export var level = 1
@export var level_condition = 10

var nearest_enemy : CharacterBody2D
var nearest_enemy_distance : float = INF

func _ready():
	$Sprite2D.play("idle")

func _physics_process(delta: float) -> void:
	
	if nearest_enemy:
		nearest_enemy_distance = nearest_enemy.seperation
	else:
		nearest_enemy_distance = INF
	
	if Input.is_action_pressed("ui_right"):
		velocity.x = 1
	elif Input.is_action_pressed("ui_left"):
		velocity.x = -1
	else:
		velocity.x = 0
	if Input.is_action_pressed("ui_up"):
		velocity.y = -1
	elif Input.is_action_pressed("ui_down"):
		velocity.y = 1
	else:
		velocity.y = 0
	
	velocity = velocity.normalized() * speed
	move_and_collide(velocity)
	
	if Input.is_action_pressed("ui_right"):
		$Sprite2D.play("walk")
		$Sprite2D.flip_h = false
		$Sprite2D.rotation_degrees = 6
	
	elif Input.is_action_pressed("ui_left"):
		$Sprite2D.play("walk")
		$Sprite2D.flip_h = true
		$Sprite2D.rotation_degrees = -6
	
	elif Input.is_action_pressed("ui_down"):
		$Sprite2D.play("walk")
		$Sprite2D.rotation_degrees = 0
	
	elif Input.is_action_pressed("ui_up"):
		$Sprite2D.play("walk")
		$Sprite2D.rotation_degrees = 0
	
	else:
		$Sprite2D.play("idle")
		$Sprite2D.rotation_degrees = 0
	var damage_rate = 10.0 / defense
	var overlapping_mobs = %HurtBox.get_overlapping_bodies()
	if overlapping_mobs.size() > 0:
		health -= damage_rate * overlapping_mobs.size() * delta
		var tween = get_tree().create_tween()
		tween.tween_property($Sprite2D, "modulate", Color(3, 0.25, 0.25), 0.2)
		tween.chain().tween_property($Sprite2D, "modulate", Color(1, 1, 1), 0.2)
		%ProgressBar.value = health
		if health <= 0.0:
			death.emit()

func level_check():
	%Exp.value = exp
	if exp >= %Exp.max_value:
		print("level up!")
		level += 1
		%Level.text = "Lv: " + str(level)
		%Options.show_option()
		exp = 0
		%Exp.value = exp
		if level == 3:
			level_condition += level_condition
			%Exp.max_value = level_condition
		elif level == 7:
			level_condition += level_condition
			%Exp.max_value = level_condition

func _on_hurt_box_area_entered(area: Area2D) -> void:
	if area.is_in_group("exp"):
		exp += 2
		level_check()
		area.queue_free()
