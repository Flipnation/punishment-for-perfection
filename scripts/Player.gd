extends CharacterBody2D


@export var speed = 3
@export var countdown = 50
@export var health = 100
@export var damage = 10
var dynamic_count = countdown

func _ready():
	$Sprite2D.play("idle")
	$SwordLeft/SwordSprite.connect("animation_finished", Callable(self, "_on_anim_finished"))

func _physics_process(delta: float) -> void:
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
	if dynamic_count != 0:
		dynamic_count -= 1
	if dynamic_count == 0:
		_countdown_end()

func _countdown_end():
	$SwordLeft.visible = true
	$SwordLeft.monitorable = true
	$SwordLeft/SwordSprite.play("default")

func _on_anim_finished():
	$SwordLeft.visible = false
	$SwordLeft.monitorable = false
	dynamic_count = countdown
