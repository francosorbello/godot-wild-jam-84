extends Node2D
class_name GameEntity

@export var stats : EnemyStatResource

var health : Health

func _ready() -> void:
	health = get_node("Health")
	if not health:
		push_error("No health detected as a child (node must be named \"Health\")")
	else:
		health.died.connect(_on_died)    
	
func _on_died(_entity : Node):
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

func _on_death_anim_finished(_anim_name : String):
	queue_free()
