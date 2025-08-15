extends AudioStreamPlayer

@export var health : Health

func _ready():
    health.damaged.connect(_on_damage_received)

func _on_damage_received(_entity, _type, _amount, _incrementer, _multiplier, _applied):
    play_hit()

func play_hit():
    pitch_scale = randf_range(0.7,1.3)
    play()