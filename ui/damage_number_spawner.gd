extends Marker2D

@export var health : Health
@export var damage_number_scene : PackedScene

func _ready():
    health.damaged.connect(_on_damage)
    pass

func _on_damage(_entity, _type, amount, _incrementer, _multiplier, _applied):
    var damage_number_instance = damage_number_scene.instantiate() as Label
    add_child(damage_number_instance)
    damage_number_instance.global_position = global_position
    damage_number_instance.start(amount)