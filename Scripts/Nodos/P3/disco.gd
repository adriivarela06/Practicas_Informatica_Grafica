extends Node3D

const velocidad_rotacion := deg_to_rad(180.0)
var girando := false

func _process(delta: float) -> void:
	if girando:
		rotation.y += velocidad_rotacion * delta

func play() -> void:
	girando = true

func stop() -> void:
	girando = false
