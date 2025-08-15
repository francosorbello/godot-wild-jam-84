extends Node2D

@export var spawn_path : Path2D
@export var enemy_scene : PackedScene

func _ready() -> void:
    $SpawnTimer.start()

func spawn_enemy():
    var enemy_instance = enemy_scene.instantiate() as Node2D
    add_child(enemy_instance)
    enemy_instance.global_position = spawn_path.get_spawn_position()

func _on_spawn_timer_timeout() -> void:
    spawn_enemy()
    pass # Replace with function body.
