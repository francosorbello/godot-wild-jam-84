extends Agent

@onready var original_scale = $Sprite2D.scale

var damage : int = 1
signal true_dead

func flip_to_target(target_pos : Vector2):
    # $Sprite2D.flip_h = target_pos.x > global_position.x
    var look_left : bool = target_pos.x > global_position.x
    var new_scale = original_scale
    new_scale.x *= -1 if look_left else 1
    
    var tween = create_tween()
    # $Sprite2D.scale = new_scale
    tween.tween_property($Sprite2D, "scale",new_scale,0.2)

# func _draw():
#     draw_circle(Vector2.ZERO,$StateMachine/SeekingState.agent_data.radius,Color.WHITE,false)    

func play_run():
    $AnimationPlayer.play("run")

func play_idle():
    $AnimationPlayer.play("idle")

func increment_damage(by_amount : int):
    damage += by_amount

func decrement_damage(by_amount : int):
    damage -= by_amount

func display_popup(text : String, color = Color.WHITE):
    $TextPopupSpawner.create_text(text,color)
    pass

func add_effect(effect_scene):
    super(effect_scene)
    display_popup("+effect",Color.GREEN)
    $EffectAddedSound.play()

func get_damage() -> int:
    return damage

func _on_health_died(_entity:Node) -> void:
    $AnimationPlayer.play("die")
    $AnimationPlayer.animation_finished.connect(_on_die_anim_finished)
    $StateMachine.transition_to("DeadState")
    
func _on_die_anim_finished(_anim_name : String):
    true_dead.emit()
    queue_free()

func get_health():
    return $Health