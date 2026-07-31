extends Node2D

func _ready() -> void:
	#mejor solucion usamos el gamemanger con sus funciones para las conexiones
	GameManager.conectar_enemigos()
	GameManager.conectar_items()
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
