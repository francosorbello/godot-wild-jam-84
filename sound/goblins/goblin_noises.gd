extends AudioStreamPlayer

@export var autostart : bool = false
@export var time_between_sounds : float = 5
@export var sounds : Array[AudioStreamMP3]

@onready var next_sound_timer : Timer = $NextSoundTimer

var _rng := RandomNumberGenerator.new()


func _ready() -> void:
	if autostart:
		start_noises()
	pass

func start_noises():
	_play_noise()
	$NextSoundTimer.start(time_between_sounds+_rng.randf_range(0,3))
	pass

func end_noises():
	$NextSoundTimer.stop()
	pass

func _play_noise():
	var sound_index = _rng.randi_range(0,len(sounds)-1)
	var sound_to_play = sounds[sound_index]
	var panner = AudioServer.get_bus_effect(2,0) as AudioEffectPanner
	if panner:
		panner.pan = _rng.randf_range(-0.5,0.5)
	pitch_scale = _rng.randf_range(0.7,1.3) 
	stream = sound_to_play
	play()

func _on_next_sound_timer_timeout() -> void:
	start_noises()
	pass # Replace with function body.
