extends State

func enter():
    $AudioStreamPlayer.pitch_scale = randf_range(0.7,1.4)
    $AudioStreamPlayer.play()