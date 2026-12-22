extends MeshInstance3D
## Hace girar una moneda 3D. Este script ya está terminado.

func _process(delta: float) -> void:
	rotate_y(2.0 * delta)   # 2 radianes por segundo, en cualquier ordenador
