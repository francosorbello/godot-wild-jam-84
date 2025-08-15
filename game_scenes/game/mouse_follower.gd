extends Marker2D

func _physics_process(_delta):
    if Input.is_action_just_released("click"):
        position = get_global_mouse_position()