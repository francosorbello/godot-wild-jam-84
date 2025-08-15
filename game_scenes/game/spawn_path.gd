extends Path2D

func get_spawn_position() -> Vector2:
    $SpawnPathFollow.progress_ratio = randf()
    return $SpawnPathFollow.global_position
    