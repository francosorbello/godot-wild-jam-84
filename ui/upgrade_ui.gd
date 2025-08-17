extends Control

@export_group("Debug")
@export var debug : bool = false
@export var test_upgrades : Array[UpgradeResource]

func _ready():
    if debug:
        var i = 0
        for child in $HBoxContainer.get_children():
            if child is Button:
                child.set_upgrade(test_upgrades[i])
                i += 1
            if i >= len(test_upgrades):
                break
    visible = false
    Global.exp_manager.level_up.connect(_on_level_up)

func _on_level_up(_level : int):
    $AudioStreamPlayer.play()
    await get_tree().create_timer(0.1).timeout
    visible = true
    get_tree().paused = true
    pass

func _on_upgrade_selected(_upgrade : UpgradeResource):
    get_tree().paused = false
    visible = false
    _upgrade.do_effect(self)
