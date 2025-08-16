extends Button

var _upgrade : UpgradeResource

signal upgrade_selected(upgrade : UpgradeResource)

func _ready() -> void:
    # visible = false
    pass

func set_upgrade(upgrade : UpgradeResource):
    $Container/Icon.texture = upgrade.upgrade_icon
    $Container/Title.text = upgrade.upgrade_name
    $Container/Description.text = upgrade.upgrade_description
    _upgrade = upgrade

func _on_pressed() -> void:
    upgrade_selected.emit(_upgrade)