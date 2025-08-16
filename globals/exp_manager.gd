extends Node
class_name EXPManager

@export_group("Exp variables(deprecated)")
@export var exponent : float = 1.8
@export var lineal_multiplier : int = 4
@export var base_exp : int = 8

@export_group("Linear exp")
@export var initial_exp_required : int = 5
@export var less_than_20_exp_required : int = 10
@export var less_than_40_exp_required : int = 13
@export var more_than_40_exp_required : int = 15

var current_level : int = 1
var current_exp : int = 0
var total_exp : int = 0

signal level_up(to_level : int)
signal exp_added(amount : int)

var _level_20_max_exp : int = initial_exp_required + 18 * less_than_20_exp_required
var _level_40_max_exp : int = _level_20_max_exp + 20 * less_than_40_exp_required

func add_exp(amount : int):
    total_exp += amount
    current_exp += amount

    exp_added.emit(amount)

    while current_exp >= get_current_linear_required_exp():
        current_exp -= get_current_linear_required_exp()
        _do_level_up()

func _do_level_up():
    current_level += 1
    level_up.emit(current_level)

func get_required_experiencie(for_level : int) -> int:
    return pow(for_level, exponent) as int + for_level * lineal_multiplier + base_exp

func get_current_required_experience() -> int:
    return get_required_experiencie(current_level+1)

func get_linear_required_experience(for_level : int) -> int:
    if for_level <= 2:
        return initial_exp_required

    if for_level <= 20:
        return initial_exp_required + (for_level-2)*less_than_20_exp_required
    
    if for_level <= 40:
        return _level_20_max_exp + (for_level - 20) * less_than_40_exp_required
    else:
        return _level_40_max_exp + (for_level - 40) * more_than_40_exp_required

func get_current_linear_required_exp() -> int:
    return get_linear_required_experience(current_level+1)