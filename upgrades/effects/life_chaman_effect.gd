extends Area2D

func do_heal():
    var overlaping_areas = get_overlapping_areas()
    var healed_entities : Array = []
    print("healing found %d areas"%len(overlaping_areas))
    for overp_area in overlaping_areas:
        var agent = overp_area.get_parent()
        if agent.has_method("get_health") and not healed_entities.has(agent):
            if not agent.get_health().is_full():
                agent.get_health().heal(1)
                agent.display_popup("+ healed",Color.GREEN)
            healed_entities.append(agent)

func _on_effect_timer_timeout() -> void:
    do_heal()
    pass