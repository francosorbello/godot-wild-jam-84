extends Control

@export var upgrades : Array[UpgradeResource]

@export_group("Debug")
@export var debug : bool = false
@export var test_upgrades : Array[UpgradeResource]

func _ready():
	if debug:
		set_upgrades(test_upgrades)	
	visible = false
	Global.exp_manager.level_up.connect(_on_level_up)

func _on_level_up(_level : int):
	$AudioStreamPlayer.play()
	set_upgrades(select_upgrades())
	await get_tree().create_timer(0.1).timeout
	visible = true
	get_tree().paused = true
	pass

func _on_upgrade_selected(_upgrade : UpgradeResource):
	get_tree().paused = false
	visible = false
	_upgrade.do_effect(self)

func set_upgrades(selected_upgrades : Array[UpgradeResource]):
	var i = 0
	for child in $HBoxContainer.get_children():
		if child is Button:
			child.set_upgrade(selected_upgrades[i])
			i+=1
		if i >= len(selected_upgrades):
			break

func select_upgrades() -> Array[UpgradeResource]:
	var selected_upgrades : Array[UpgradeResource] = []
	var current_upgrades = upgrades.duplicate()

	var upgrade_index = randi_range(0,len(current_upgrades)-1)
	selected_upgrades.append(current_upgrades[upgrade_index])
	current_upgrades.remove_at(upgrade_index)

	upgrade_index = randi_range(0,len(current_upgrades)-1)
	selected_upgrades.append(current_upgrades[upgrade_index])
	current_upgrades.remove_at(upgrade_index)

		
	upgrade_index = randi_range(0,len(current_upgrades)-1)
	selected_upgrades.append(current_upgrades[upgrade_index])
	current_upgrades.remove_at(upgrade_index)

	return selected_upgrades
	
