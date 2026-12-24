extends SpotLight3D

@export var noise: FastNoiseLite
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	light_energy = noise.get_noise_1d(Time.get_ticks_msec() * 0.25)*0.25 + 1
