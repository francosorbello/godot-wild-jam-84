extends Node2D

var started = false
var current_radius = 0

@export var inner_color : Color = Color.GRAY
@export var outer_color : Color = Color.WHITE

var _target_radius : int

func start(time : float, radius : int):
    started = true
    _target_radius = radius
    var tween = create_tween()
    tween.tween_property(self, "current_radius",radius,time)
    tween.tween_callback(func():
        started = false
        current_radius = 0
    )

func _process(_delta):
    queue_redraw()

func _draw() -> void:
    if not started:
        return

    draw_circle(Vector2.ZERO,_target_radius,inner_color)
    draw_circle(Vector2.ZERO,current_radius,outer_color)    