extends Node3D

@export var reproductor: AudioStreamPlayer
const velocidad_giro := deg_to_rad(90.0)

func _process(delta: float) -> void:
	var direccion = 0.0
	
	if Input.is_action_pressed("Volume_Up"):
		direccion -= 1.0
	if Input.is_action_pressed("Volume_Down"):
		direccion += 1.0
		
	if direccion != 0.0:
		rotation.y += direccion * velocidad_giro * delta
		
		if rotation.y > deg_to_rad(90.0):
			rotation.y = deg_to_rad(90.0)
		elif rotation.y < deg_to_rad(-90.0):
			rotation.y = deg_to_rad(-90.0)
		
		var porcentaje = (90.0 - rotation_degrees.y) / 180.0
		reproductor.volume_db = linear_to_db(porcentaje)
