extends Node

signal vidas_actualizadas(vidas)


#variables globales
var player : CharacterBody2D

var vidas = 5
var puntos_totales = 0
var puntos_nivel = 0
var tiempo_nivel = 0
#var tiempos = {}
var nivel_actual = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#para el level test funciona pero pensando en un flujo mas completo mejor conexiones directas en cada nivel
	#conectar_enemigos()
	#conectar_items()
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func registrar_player(nuevo_player):
	print(nuevo_player)
	player = nuevo_player

func conectar_enemigos():
	for enemigo in get_tree().get_nodes_in_group("enemigo"):
		if !enemigo.danio_al_player.is_connected(recibir_danio):
			print("conectando al enemigo con el jugador")
			enemigo.danio_al_player.connect(recibir_danio)

func conectar_items():
	for item in get_tree().get_nodes_in_group("item"):
		if item.has_signal("sumar_puntos"):
			if !item.sumar_puntos.is_connected(recibir_puntos):
				item.sumar_puntos.connect(recibir_puntos)

func recibir_danio(danio, posicion_enemigo):
	player.recibir_danio(danio, posicion_enemigo)
	vidas = player.vida
	vidas_actualizadas.emit(vidas)

func recibir_puntos(cantidad):
	puntos_totales += cantidad
	puntos_nivel += cantidad
