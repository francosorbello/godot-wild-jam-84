extends State

@export var arrow_scene : PackedScene
@export var moving_treshold : float = 200

var target : Node2D

func enter():
    $AttackTimer.start()
    attack_target()
    state_owner.play_idle_anim()

func exit():
    $AttackTimer.stop()
    if target and target.true_dead.is_connected(_on_target_died):
        target.true_dead.disconnect(_on_target_died)
        target = null

func receive_message(message : Dictionary):
    if message.has("target") and message["target"]:
        target = message["target"]
        target.true_dead.connect(_on_target_died)
            
func _on_target_died():
    state_machine.transition_to("MovingState")

func pyhsics_update(_delta: float):
    if target:
        if state_owner.global_position.distance_to(target.global_position) > moving_treshold:
            state_machine.transition_to("MovingState")
            return

func attack_target():
    if target:
        var arrow = arrow_scene.instantiate()
        get_tree().root.add_child(arrow)
        arrow.global_position = state_owner.global_position
        arrow.direction = (target.global_position - state_owner.global_position).normalized()
        arrow.look_at(target.global_position)     

func _on_attack_timer_timeout() -> void:
    attack_target()
