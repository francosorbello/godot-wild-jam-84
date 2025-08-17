extends Node2D

@export var bee_scene : PackedScene
@export var number_to_spawn : int = 20

var rng = RandomNumberGenerator.new()

var max_spawn_amount : int = 3

func _ready():
    for _i in range(0,number_to_spawn):
        var bee_instance = bee_scene.instantiate()
        var rx = randi_range(0,50)
        var ry = randi_range(0,50)
        add_child(bee_instance)
        bee_instance.global_position = position+Vector2(rx,ry)

func create_at(pos : Vector2):
    call_deferred("create_at_deferred",pos)

func create_at_deferred(pos : Vector2):
    var _spawn_amount = randi_range(1,max_spawn_amount)
    $SpawnSound.play()
    for _i in range(0,_spawn_amount):
        var goblin_instance = bee_scene.instantiate() as Node2D
        add_child(goblin_instance)
        goblin_instance.global_position = pos

func increment_goblin_spawn_amount(by_amount : int):
    max_spawn_amount+= by_amount

func increment_damage(amount : int):
    for child in get_children():
        if child is Agent:
            child.increment_damage(amount)
    pass

func attach_effect_to_random(effect_scene : PackedScene):
    var random_agent_index = randi_range(0,len(Global.agent_manager.agents)-1)
    var random_agent = Global.agent_manager.agents[random_agent_index]

    random_agent.add_effect(effect_scene) 