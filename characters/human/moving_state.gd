extends State

var target : Agent

func enter():
	await get_tree().create_timer(0.1).timeout
	find_target()
	if not state_owner.stats:
		push_error("State owner doesnt have a stats property")
	
	if state_owner.has_method("play_run_anim"):
		state_owner.play_run_anim()
	else:
		push_error("State owner doesnt have a play_run_anim method")
		

func pyhsics_update(delta: float):
	if state_owner.stats and target:
		var direction = target.global_position - state_owner.global_position 
		state_owner.global_position += direction.normalized() * state_owner.stats.base_speed * delta
		state_owner.flip_to_target(target.global_position)

func find_target():
	target = Global.agent_manager.get_random_agent()
	if target:
		target.true_dead.connect(_on_target_died)

func _on_target_died():
	target = null
	find_target()
