extends UpgradeResource
class_name EffectUpgradeResource

@export var effect_to_attach : PackedScene

func do_effect(_anchor : Node):
    var goblin_spawner = _get_goblin_spawner(_anchor)
    goblin_spawner.attach_effect_to_random(effect_to_attach)
