extends Node2D

@export var goblin_spawner : Node2D

func _ready():
	if not goblin_spawner:
		goblin_spawner = get_tree().get_first_node_in_group("beespawner")

func _on_health_died(_entity:Node) -> void:
	goblin_spawner.create_at(global_position)
	queue_free()
