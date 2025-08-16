extends Node2D

@export var goblin_spawner : Node2D

func _on_health_died(_entity:Node) -> void:
    goblin_spawner.create_at(global_position)
    queue_free()