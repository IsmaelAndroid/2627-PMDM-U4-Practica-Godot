extends CharacterBody2D
## Mueve al jugador con las flechas del teclado.

@export var velocidad: float = 300.0   # píxeles por segundo (se puede cambiar en el Inspector)

func _physics_process(_delta: float) -> void:
	# Entrada: qué flechas están pulsadas. Devuelve un vector: derecha es (1, 0).
	var direccion := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")

	# TEORÍA · _physics_process se repite 60 veces por segundo: es el bucle del juego.
	#   velocity         -> hacia dónde y a qué velocidad va el cuerpo
	#   move_and_slide() -> lo mueve y lo frena si choca con un muro (subsistema de física)
	#
	# TODO 1 · Haz que el jugador se mueva (2 líneas):
	#   a) guarda en velocity la direccion multiplicada por la velocidad
	#   b) llama a move_and_slide()
	pass   # borra esta línea al hacer el TODO 1
