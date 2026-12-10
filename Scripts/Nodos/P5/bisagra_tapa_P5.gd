extends Node3D

var angulo_buscado := 0.0
var velocidad_rotacion := 3.0
var abierta := false

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Open"):
		alternar_tapa()
	
	rotation.x = lerp_angle(rotation.x, angulo_buscado, velocidad_rotacion * delta)

func alternar_tapa() -> void:
	abierta = !abierta
	if abierta:
		angulo_buscado = deg_to_rad(-90.0)
	else:
		angulo_buscado = 0.0
