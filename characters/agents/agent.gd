extends Node2D
class_name Agent

signal died

func _ready():
    Global.agent_manager.add_agent(self)

func _exit_tree() -> void:
    Global.agent_manager.unsuscribe(self)
    died.emit()