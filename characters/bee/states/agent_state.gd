extends State
class_name AgentState

@export var agent_data : AgentData

var velocity : Vector2
var acceleration : Vector2

func apply_force(force : Vector2):
    acceleration += force/agent_data.mass

func _physics_process(_delta):
    velocity += acceleration
    state_owner.global_position += velocity * _delta
    acceleration = Vector2.ZERO
