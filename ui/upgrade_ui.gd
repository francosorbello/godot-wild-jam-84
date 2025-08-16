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

func _on_upgrade_selected(_upgrade : UpgradeResource):
    pass
