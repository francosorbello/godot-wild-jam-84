extends Node
class_name AgentManager

var agents : Array[Agent] = []

func _ready():
    pass

func suscribe(agent : Agent):
    agents.append(agent)

func unsuscribe(agent : Agent):
    agents.erase(agent)

func clear():
    agents.clear()