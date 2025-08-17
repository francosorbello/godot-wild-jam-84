@tool
extends Control

@export var bar_color : Color = Color.RED


@export var health: Health = null:
    set(new_health):
        health = new_health
        if Engine.is_editor_hint():
            update_configuration_warnings()

func _ready():
    if Engine.is_editor_hint():
        return
    if $ProgressBar:
        var current_theme = $ProgressBar.get_theme_stylebox("fill").duplicate()
        current_theme.bg_color = bar_color
        $ProgressBar.add_theme_stylebox_override("fill",current_theme)
        $ProgressBar.value = 100
    if health:
        health.damaged.connect(on_damaged)
        health.healed.connect(on_healed)
    else:
        push_error("Life bar is not connected to a health node")

func _get_configuration_warnings() -> PackedStringArray:
    var warnings := PackedStringArray()
    
    if health is not Health:
        warnings.append("This node requires a 'Health' component")
    
    return warnings

func on_damaged(_entity, _type, _amount, _incrementer, _multiplier, _applied):
    update_bar(_amount,-1)

func on_healed(_entity, _type, _amount, _incrementer, _multiplier, _applied):
    update_bar(_amount,1)

func update_bar(_amount, mod):
    var new_value = _amount*100/health.max
    $ProgressBar.value += new_value * mod
    if $ProgressBar.value == 0:
        $ProgressBar.visible = false