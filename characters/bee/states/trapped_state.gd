extends State

@export var damage_component : Area2D
@export var life_bar : Control

func enter():
    damage_component.process_mode = Node.PROCESS_MODE_DISABLED
    life_bar.visible = false

func exit():
    damage_component.process_mode = Node.PROCESS_MODE_INHERIT
    life_bar.visible = true
