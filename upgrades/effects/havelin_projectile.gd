extends Area2D

@export var speed : float = 50

var direction : Vector2 = Vector2.ZERO

func _physics_process(delta):
    global_position += direction * speed * delta
    pass

func _on_area_entered(area:Area2D) -> void:
    if area.get_parent() is GameEntity:
        area.get_parent().health.damage(1)
    queue_free()        


func _on_life_timer_timeout() -> void:
    queue_free()
