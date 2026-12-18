extends Resource
class_name Weapon

@export var title: String
@export var texture: Texture2D

@export var speed: float
@export var cooldown: float
@export var damage: float

@export var projectile_node : PackedScene = preload("res://Scenes/projectile.tscn")
@export var arrow_node : PackedScene = preload("res://Scenes/arrow.tscn")
@export var bow_scene : PackedScene = preload("res://Scenes/Bow.tscn")
func activate(_source, _target, _scene_tree):
	pass
