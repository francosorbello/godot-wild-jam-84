extends Area2D

@export var havelin_scene : PackedScene

var target : GameEntity
# var
func _on_attack_timer_timeout() -> void:
    if target:
        attack_target()
        return
    
    var overlapping_enemies = get_overlapping_areas()
    if overlapping_enemies.is_empty():
        return
    
    var distance_squared = global_position.distance_squared_to(overlapping_enemies[0].global_position)
    var closest_enemy = overlapping_enemies[0]
    
    for enemy_area_overlap in overlapping_enemies:
        var dist = global_position.distance_squared_to(enemy_area_overlap.global_position)
        if dist < distance_squared:
            closest_enemy = enemy_area_overlap
            distance_squared = dist
    
    target = closest_enemy.get_parent()
    attack_target()

func attack_target():
    $AudioStreamPlayer.play()
    var havelin_instance = havelin_scene.instantiate()
    get_tree().root.add_child(havelin_instance)
    havelin_instance.global_position = global_position
    havelin_instance.direction = (target.global_position - global_position).normalized()
    havelin_instance.look_at(target.global_position)