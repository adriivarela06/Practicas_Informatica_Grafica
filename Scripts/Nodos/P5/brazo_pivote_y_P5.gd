extends Node3D

@export var reproductor: AudioStreamPlayer
@export var disco: Node3D

const duracion_cancion = 17.6
const angulo_x := deg_to_rad(-5.0)
const angulo_y := deg_to_rad(-10.0)
const angulo_inicio := 0.0
const angulo_disco:= deg_to_rad(-43.0)
const umbral := 0.01
const velocidad_rotacion := deg_to_rad(90.0)
const velocidad_rotacion_musica := abs(angulo_disco - angulo_y) /  duracion_cancion

var estado := 0
var play := false

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Play"):
		alternar_play()
	
	if play:
		if estado == 0:
			$BrazoPivoteX.rotation.x = lerp_angle($BrazoPivoteX.rotation.x, angulo_x, velocidad_rotacion * delta)
			if abs($BrazoPivoteX.rotation.x - angulo_x) < umbral:
				estado += 1
		
		elif estado == 1:
			rotation.y = lerp_angle(rotation.y, angulo_y, velocidad_rotacion * delta)
			if abs(rotation.y - angulo_y) < umbral:
				estado += 1
				disco.play()
		
		elif estado == 2:
			$BrazoPivoteX.rotation.x = lerp_angle($BrazoPivoteX.rotation.x, angulo_inicio, velocidad_rotacion * delta)
			if abs($BrazoPivoteX.rotation.x - angulo_inicio) < umbral:
				estado += 1
				reproductor.play()
		
		elif estado == 3:
			rotation.y -= velocidad_rotacion_musica * delta
			if abs(rotation.y - angulo_disco) < umbral:
				estado += 1
				reproductor.stop()
				play = false
	
	else:
		if estado == 4:
			$BrazoPivoteX.rotation.x = lerp_angle($BrazoPivoteX.rotation.x, angulo_x, velocidad_rotacion * delta)
			if abs($BrazoPivoteX.rotation.x - angulo_x) < umbral:
				estado += 1
				disco.stop()
		
		elif estado == 5:
			rotation.y = lerp_angle(rotation.y, angulo_inicio, velocidad_rotacion * delta)
			if abs(rotation.y - angulo_inicio) < umbral:
				estado += 1
		
		elif estado == 6:
			$BrazoPivoteX.rotation.x = lerp_angle($BrazoPivoteX.rotation.x, angulo_inicio, velocidad_rotacion * delta)
			if abs($BrazoPivoteX.rotation.x - angulo_inicio) < umbral:
				estado = 0

func alternar_play() -> void:
	if play:
		play = false
		estado = 4
		reproductor.stop()
	elif !play and estado == 0:
		play = true
