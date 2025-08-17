extends Node

func _ready() -> void:
	Console.add_command("damage_all",damage_all)

func damage_all():
	for agent in Global.agent_manager.agents:
		agent.get_health().damage(1)
