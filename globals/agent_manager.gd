extends Node
class_name AgentManager

var agents : Array[Agent] = []

func _ready():
    pass

func add_agent(agent : Agent):
    agents.append(agent)

func unsuscribe(agent : Agent):
    agents.erase(agent)

func clear():
    agents.clear()

func get_random_agent() -> Agent:
    if len(agents) > 0:
        return agents[0]
    return null