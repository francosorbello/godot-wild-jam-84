extends Control

@export var health: Health = null:
    set(new_health):
        health = new_health
        if Engine.is_editor_hint():
            update_configuration_warnings()

func _ready():
    if health:
        health.damaged.connect(on_damaged)

func _get_configuration_warnings() -> PackedStringArray:
    var warnings := PackedStringArray()
    
    if health is not Health:
        warnings.append("This node requires a 'Health' component")
    
    return warnings

func on_damaged(_entity, _type, _amount, _incrementer, _multiplier, _applied):
    $ProgressBar.value -= _amount