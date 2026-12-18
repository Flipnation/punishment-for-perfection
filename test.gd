extends Weapon
class_name Arrow
@export var total_distance: float
var bow: Node2D

func equip(owner_node: Node) -> void:
	if bow == null:
		bow = bow_scene.instantiate()
		owner_node.add_child(bow)


func activate(source, target, scene_tree):
	if bow:
		bow.shoot(source, target, scene_tree, arrow_node, damage, speed, total_distance)
	else:
		equip(source)
