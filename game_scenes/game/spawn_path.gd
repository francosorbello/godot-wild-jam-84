extends Path2D

func get_spawn_position() -> Vector2:
    $SpawnPathFollow.progress_ratio = randf()
    return $SpawnPathFollow.global_position

func get_second_spawn_position() -> Vector2:
    $SpawnPathFollow2.progress_ratio = randf()
    return $SpawnPathFollow2.global_position