extends AgentState

@export var idle_treshold : float = 1
var target_position : Vector2

var just_entered : bool = false

func enter():
	set_target_pos()
	state_owner.play_run()
	just_entered = true

func set_target_pos():
	target_position = $MousePosGetter.get_global_mouse_position()
	state_owner.flip_to_target(target_position)

func update(_delta):
	if Input.is_action_just_released("click"):
		set_target_pos()

func pyhsics_update(delta: float):
	var seek_force = seek_target(target_position)
	var repel_force = repel_neighbours()

	apply_force(repel_force* 0.1)
	apply_force(seek_force * 1)
	
	super(delta)
	if not just_entered and velocity.length_squared() < idle_treshold:
		velocity = Vector2.ZERO
		state_machine.transition_to("IdleState")
	just_entered = false
	

func seek_target(target_pos : Vector2) -> Vector2:
	var desired_velocity : Vector2 = target_pos - state_owner.global_position
	var current_speed = agent_data.max_speed
	
	var distance_to_target : float = state_owner.global_position.distance_to(target_pos)
	if distance_to_target < Global.DISTANCE_TRESHOLD:
		# if distance_to_target < Global.SMALL_DISTANCE_TRESHOLD * 2:
		# 	return Vector2.ZERO
		current_speed = roundi(lerpf(0.0,agent_data.max_speed,distance_to_target/Global.DISTANCE_TRESHOLD))
		
	desired_velocity = desired_velocity.normalized() * current_speed 

	var steering_force : Vector2 = desired_velocity - velocity
	steering_force = steering_force.normalized()
	steering_force.limit_length(agent_data.max_force)
	return steering_force

func repel_neighbours():
	var neighbours : Array[Agent] = Global.agent_manager.agents
	
	if len(neighbours) == 0:
		return Vector2.ZERO

	var count = 0
	var avg_desired_velocity : Vector2 = Vector2.ZERO
	for neighbour in neighbours:
		if neighbour == state_owner:
			continue
		var dist = neighbour.global_position.distance_to(state_owner.global_position)
		if dist < agent_data.radius * 2:
			var desired_velocity = (state_owner.global_position - neighbour.global_position).normalized()
			desired_velocity *= 1/dist
			# desired_force *= max_speed
			avg_desired_velocity += desired_velocity
			count += 1
			
	if count == 0:
		return Vector2.ZERO
	
	avg_desired_velocity = avg_desired_velocity.normalized() * agent_data.max_repel_speed
	#  = avg_desired_velocity/len(neighbours) * agent_data.max_speed
	var steering_force = avg_desired_velocity - velocity 
	steering_force.limit_length(agent_data.max_force)
	return steering_force
