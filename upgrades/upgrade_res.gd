extends Resource
class_name UpgradeResource

@export var upgrade_name : String
@export var upgrade_description : String
@export var upgrade_icon : Texture

var guid = UUIDGenerator.generate_uuid()

func do_effect(_anchor : Node):
    pass

func _get_goblin_spawner(anchor : Node):
    var goblin_spawner = anchor.get_tree().get_first_node_in_group("beespawner")
    return goblin_spawner