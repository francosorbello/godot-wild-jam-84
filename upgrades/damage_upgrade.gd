extends UpgradeResource

func do_effect(_anchor : Node):
    var goblin_spawner = _get_goblin_spawner(_anchor)
    goblin_spawner.increment_damage(1)
