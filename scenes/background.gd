extends TextureRect
@export var cloud_colors : GradientTexture2D
@export var cloud_noise : NoiseTexture3D

var target_cloudy : float = 1
var next_target : float = 1

func _ready() -> void:
	cloud_noise.noise.seed = randi_range(-10,10)
