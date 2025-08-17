extends Area2D

enum DetectionType
{
	DETECT_GOBLINS,
	DETECT_ENEMIES
}

@export var speed : float = 50
@export var detection_type : DetectionType = DetectionType.DETECT_ENEMIES

var direction : Vector2 = Vector2.ZERO

func _physics_process(delta):
	global_position += direction * speed * delta
	pass

func _on_area_entered(area:Area2D) -> void:
	if detection_type == DetectionType.DETECT_ENEMIES and area.get_parent() is GameEntity:
		area.get_parent().health.damage(1)

	if detection_type == DetectionType.DETECT_GOBLINS and area.get_parent() is Agent:
		area.get_parent().get_health().damage(1)
	queue_free()        


func _on_life_timer_timeout() -> void:
	queue_free()
