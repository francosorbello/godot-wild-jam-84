extends Area2D


@export var owner_health : Health
@export var delay_time : float = 1

var radius : int
var started := false

func _ready():
	$Timer.wait_time = delay_time
	var col_shape = get_node_or_null("CollisionShape2D")
	if col_shape and col_shape.shape is CircleShape2D:
		radius = col_shape.shape.radius
	if owner_health:
		owner_health.died.connect(_on_died)

func _on_died(_ent : Node):
	queue_free()

func _on_area_entered(area:Area2D) -> void:
	if area is HurtBox2D and not started:
		_start_delay()

func _start_delay():
	started = true
	$Timer.start()
	$DamageAreaDraw.start(delay_time,radius)

func _on_timer_timeout() -> void:
	if owner_health and owner_health.is_dead():
		return
	var overlaping_areas = get_overlapping_areas()
	var targets_found : int = 0
	for overlap_area in overlaping_areas:
		if overlap_area is HurtBox2D:
			targets_found += 1
			overlap_area.health.damage(get_parent().get_damage())
	
	print("Found %d targets"%targets_found)
	if targets_found == 0:
		started = false
		$Timer.stop()
	else:
		_start_delay()
