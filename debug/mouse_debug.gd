extends Node2D

func _process(_delta):
    if Input.is_action_just_released("click"):
        queue_redraw()

func _draw():
    draw_circle(get_global_mouse_position(),Global.DISTANCE_TRESHOLD,Color.BLUE,false)
    draw_circle(get_global_mouse_position(),Global.SMALL_DISTANCE_TRESHOLD,Color.LIGHT_BLUE,false)