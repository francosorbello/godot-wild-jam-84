extends Resource
class_name UpgradeResource

@export var upgrade_name : String
@export var upgrade_description : String
@export var upgrade_icon : Texture

var guid = UUIDGenerator.generate_uuid()

func do_effect(_params : Dictionary):
    pass
