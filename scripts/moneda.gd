extends Area2D
## Una moneda: avisa cuando el jugador la toca y desaparece.

signal recogida   # señal propia: la escucha juego.gd

func _ready() -> void:
	# TEORÍA · Una señal es un aviso. Area2D emite body_entered cuando un cuerpo entra
	#   en su zona. Si nadie está conectado a la señal, el aviso se pierde.
	#   nombre_de_la_señal.connect(función) -> cuando salte la señal, llama a la función
	#
	# TODO 3 · Conecta la señal body_entered con la función _al_entrar (1 línea).
	pass   # borra esta línea al hacer el TODO 3

func _al_entrar(_cuerpo: Node2D) -> void:
	recogida.emit()   # avisa al juego
	queue_free()      # borra la moneda de la escena
