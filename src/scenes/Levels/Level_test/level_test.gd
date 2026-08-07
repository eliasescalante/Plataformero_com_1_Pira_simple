extends Node2D

func _ready() -> void:
	#mejor solucion usamos el gamemanger con sus funciones para las conexiones
	GameManager.conectar_enemigos()
	GameManager.conectar_items()
	GameManager.conectar_meta()
	GameManager.mostrar_hud()
	GameManager.contar_items()
	GameManager.iniciar_nivel()
	AudioManager.play_music_level()
