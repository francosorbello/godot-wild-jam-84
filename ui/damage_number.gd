extends Label

func start(value:int) -> void:
    text = str(value)
    var tween = create_tween()
    tween.tween_property(self,"position:y",position.y-20,0.3)
    # tween.set_parallel(true)
    # tween.tween_property(self,"scale:y",0,0.5)
    tween.tween_callback(func():
        queue_free()
    )
