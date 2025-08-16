extends Node

const DISTANCE_TRESHOLD = 50
const SMALL_DISTANCE_TRESHOLD = 25

@onready var agent_manager : AgentManager = $AgentManager
@onready var exp_manager : EXPManager = $EXPManager