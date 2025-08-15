extends Control

@export var health: Health = null:
    set(new_health):
        health = new_health
        if Engine.is_editor_hint():
            update_configuration_warnings()

func _ready():
    $ProgressBar.value = 100
    if health:
        health.damaged.connect(on_damaged)
    else:
        push_error("Life bar is not connected to a health node",self.name)

func _get_configuration_warnings() -> PackedStringArray:
    var warnings := PackedStringArray()
    
    if health is not Health:
        warnings.append("This node requires a 'Health' component")
    
    return warnings

func on_damaged(_entity, _type, _amount, _incrementer, _multiplier, _applied):
    var new_value = _amount*100/health.max
    $ProgressBar.value -= new_value
    if $ProgressBar.value == 0:
        $ProgressBar.visible = false