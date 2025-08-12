extends State

func update(_delta):
    if Input.is_action_just_released("click"):
        state_machine.transition_to("SeekingState")
