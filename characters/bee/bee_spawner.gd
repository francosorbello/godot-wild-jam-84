extends Node2D

@export var bee_scene : PackedScene
@export var number_to_spawn : int = 20

var rng = RandomNumberGenerator.new()

func _ready():
    for _i in range(0,number_to_spawn):
        var bee_instance = bee_scene.instantiate()
        var rx = randi_range(0,50)
        var ry = randi_range(0,50)
        add_child(bee_instance)
        bee_instance.global_position = position+Vector2(rx,ry)

func create_at(pos : Vector2):
    var _spawn_amount = randi() % 3 + 1
    $SpawnSound.play()
    for _i in range(0,_spawn_amount):
        var goblin_instance = bee_scene.instantiate() as Node2D
        add_child(goblin_instance)
        goblin_instance.global_position = pos
