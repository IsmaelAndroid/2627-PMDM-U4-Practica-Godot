extends Node2D
## Lógica del juego: cuenta las monedas recogidas. Este script ya está terminado.

var recogidas := 0
var total := 0

func _ready() -> void:
	total = $Monedas.get_child_count()
	for moneda in $Monedas.get_children():
		moneda.recogida.connect(_al_recoger_moneda)
	$HUD.mostrar_monedas(recogidas, total)
	print("Árbol de la escena:")
	print_tree_pretty()   # escribe el árbol de nodos en el panel Salida

func _al_recoger_moneda() -> void:
	recogidas += 1
	$Sonido.play()
	$HUD.mostrar_monedas(recogidas, total)
