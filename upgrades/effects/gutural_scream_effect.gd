extends Area2D

@export var damage_increment : int = 1

var effect_participants : Array
func _ready() -> void:
    await get_tree().create_timer(0.5).timeout
    # $CooldownTimer.start()
    do_effect()

func do_effect():
    var overlaping_agents = get_overlapping_areas()
    for agent_area in overlaping_agents:
        var agent = agent_area.get_parent()
        if agent.has_method("increment_damage") and not effect_participants.has(agent):
            agent.increment_damage(damage_increment)
            agent.display_popup("Enraged", Color.RED)
            effect_participants.append(agent)

    if len(effect_participants) > 0:
        $EffectTimer.start()
        $AudioStreamPlayer.play()
    $CooldownTimer.start()

func _on_effect_timer_timeout() -> void:
    for agent in effect_participants:
        if agent:
            agent.decrement_damage(damage_increment)
    $CooldownTimer.start()
    effect_participants.clear()

func _on_cooldown_timer_timeout() -> void:
    do_effect()
