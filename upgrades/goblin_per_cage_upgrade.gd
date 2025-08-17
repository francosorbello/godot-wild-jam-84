extends UpgradeResource

func do_effect(anchor : Node):
    var goblin_spawner = _get_goblin_spawner(anchor)
    goblin_spawner.increment_goblin_spawn_amount(1)