extends Node2D

@export var cage_scene : PackedScene
@export var spawn_path : Path2D

func _on_timer_timeout() -> void:
    var cage = cage_scene.instantiate()
    add_child(cage)
    cage.global_position = spawn_path.get_second_spawn_position()
    pass # Replace with function body.
