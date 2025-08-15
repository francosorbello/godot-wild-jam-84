extends AgentState

func enter():
    state_owner.play_idle()

func update(_delta):
    if Input.is_action_just_released("click"):
        state_machine.transition_to("SeekingState")

func pyhsics_update(_delta):
    acceleration = Vector2.ZERO
    velocity = Vector2.ZERO
    super(_delta)

