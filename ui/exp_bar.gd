extends ProgressBar

func _ready():
    Global.exp_manager.level_up.connect(_on_level_up)
    Global.exp_manager.exp_added.connect(_on_exp_gained)

func _on_level_up(_to_level : int):
    $Label.text = "Level %d"%_to_level
    value = 0

func _on_exp_gained(_amount : int):
    value = Global.exp_manager.get_progress_percent()