extends Node2D
class_name Agent

signal died

func _ready():
    Global.agent_manager.add_agent(self)

func _exit_tree() -> void:
    # Global.agent_manager.unsuscribe(self)
    # died.emit()
    pass

func add_effect(effect_scene : PackedScene):
    var effect_instance = effect_scene.instantiate()
    add_child(effect_instance)
    var sprite_node = get_node_or_null("Sprite2D") as Sprite2D
    var tween := create_tween()
    tween.tween_property(sprite_node,"modulate",Color.CYAN,0.2)
    tween.tween_property(sprite_node,"modulate",Color.WHITE,0.2)
     