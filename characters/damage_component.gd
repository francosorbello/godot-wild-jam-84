extends Area2D

@export var health : Health
@export var debug : bool = false

var dead : bool = false
func _ready():
    health.died.connect(_on_entity_dead)
    self.area_entered.connect(_on_area_entered)

func _on_entity_dead(_entity : Node):
    dead = true
    $DamageTimer.stop()
    queue_free()
    # call_deferred("_disable_deferred")

func _disable_deferred():
    process_mode = Node.PROCESS_MODE_DISABLED

func _on_area_entered(area : Area2D):
    if dead:
        return
    if area.get_parent().has_method("get_damage"):
        health.damage(area.get_parent().get_damage())
        if $DamageTimer.is_stopped():
            $DamageTimer.start()      

func _on_damage_timer_timeout() -> void:
    if dead:
        return
    var overlap_areas : Array[Area2D] = get_overlapping_areas()
    var number_of_agents : int = 0
    var damage : int = 0
    for area in overlap_areas:
        if area.get_parent().has_method("get_damage"):
            number_of_agents += 1
            damage += area.get_parent().get_damage()
    if debug:
        print("Doing %d damage from %d goblins"%[damage,number_of_agents])
    if number_of_agents > 0:
        health.damage(damage)
    else:
        $DamageTimer.stop()
