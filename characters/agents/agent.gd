extends Node2D
class_name Agent

func _ready():
    Global.agent_manager.suscribe(self)

func _exit_tree() -> void:
    Global.agent_manager.unsuscribe(self)