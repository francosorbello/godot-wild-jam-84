extends Node

func _ready() -> void:
	Console.add_command("damage_all",damage_all)
	Console.add_command("kill_random",kill_random)
	Console.add_command("kill_all",kill_all)

func damage_all():
	for agent in Global.agent_manager.agents:
		agent.get_health().damage(1)

func kill_random():
	Global.agent_manager.agents[0].get_health().kill()

func kill_all():
	for agent in Global.agent_manager.agents:
		agent.get_health().kill()