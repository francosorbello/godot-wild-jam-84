extends Node2D

func _on_health_died(entity:Node) -> void:
    print("entity died: ", entity)

func _on_damage_timer_timeout() -> void:
    var overlap_areas : Array[Area2D] = $CollisionArea.get_overlapping_areas()
    var number_of_agents : int = 0
    for area in overlap_areas:
        if area.get_parent() is Agent:
            number_of_agents += 1
    
    if number_of_agents > 0:
        $Health.damage(10 * number_of_agents)
