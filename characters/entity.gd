extends Node2D
class_name GameEntity

@export var stats : EnemyStatResource

var health : Health

var original_scale : Vector2
var previously_looking_left : bool = false

func _ready() -> void:
    health = get_node("Health")
    original_scale = $Sprite2D.scale
    if not health:
        push_error("No health detected as a child (node must be named \"Health\")")
    else:
        health.died.connect(_on_died)
    
func _on_died(_entity : Node):
    Global.exp_manager.add_exp(stats.base_exp)
    var state_machine : StateMachine = get_node("StateMachine")
    if state_machine:
        state_machine.transition_to("DeadState")
    play_death_anim()

func play_run_anim():
    $AnimationPlayer.play("run")

func play_death_anim():
    var anim_player = $AnimationPlayer as AnimationPlayer
    anim_player.play("die")
    anim_player.animation_finished.connect(_on_death_anim_finished)

func play_idle_anim():
    $AnimationPlayer.play("idle")

func _on_death_anim_finished(_anim_name : String):
    queue_free()

func get_damage() -> int:
    return stats.base_damage

func flip_to_target(target_pos : Vector2):
    # $Sprite2D.flip_h = target_pos.x > global_position.x
    var look_left : bool = target_pos.x > global_position.x
    if look_left and previously_looking_left:
        return

    previously_looking_left = false
    
    var new_scale = original_scale
    new_scale.x *= -1 if look_left else 1
    
    var tween = create_tween()
    tween.tween_property($Sprite2D, "scale",new_scale,0.2)