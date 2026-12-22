extends CanvasLayer
## Textos que se dibujan encima del juego: monedas y FPS.

func _process(_delta: float) -> void:
	# TEORÍA · _process se ejecuta en cada fotograma. Los FPS son los fotogramas por
	#   segundo: si bajan de forma sostenida, el juego va a tirones.
	#   Engine.get_frames_per_second() -> devuelve los FPS reales
	#   $Fps                           -> es el nodo hijo que se llama Fps
	#
	# TODO 2 · Escribe los FPS en el texto del nodo Fps (1 línea).
	#   Pista: mira cómo se escribe el texto de $Monedas aquí abajo.
	pass   # borra esta línea al hacer el TODO 2

func mostrar_monedas(recogidas: int, total: int) -> void:
	$Monedas.text = "Monedas: %d de %d" % [recogidas, total]
	$Final.visible = recogidas == total
