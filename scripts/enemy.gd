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
	if alive:
		$Sprite2D.play("walk")
	else:
		$Sprite2D.play("death")
	if $NavigationAgent2D.is_navigation_finished():
		return
	var next_pos: Vector2 = $NavigationAgent2D.get_next_path_position()
	var direction: Vector2 = global_position.direction_to(next_pos)
	print(direction)
	$Sprite2D.flip_h = direction.x < 0
	$NavigationAgent2D.set_velocity(direction * speed)


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("weapon"):
		if "damage" in area:
			health -= area.damage
			print("health:",health)
			if health <= 0:
				alive = false

func recalc_path():
	$NavigationAgent2D.target_position = target.global_position
	var nav = $NavigationAgent2D
	print("target: ", nav.target_position)
	print("my pos: ", global_position)
	print("path: ", nav.get_current_navigation_path())
	print("regions: ", NavigationServer2D.map_get_regions(nav.get_navigation_map()).size())
func _on_navigation_agent_2d_velocity_computed(safe_velocity: Vector2) -> void:
	velocity = safe_velocity
	move_and_slide()


func _on_recalc_timer_timeout() -> void:
	recalc_path()
