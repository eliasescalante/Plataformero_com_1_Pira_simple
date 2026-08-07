extends Node

#señales
signal vidas_actualizadas(vidas)
signal actualizar_puntos(puntos)
signal tiempo_actualizado(tiempo)

#variables globales
var player : CharacterBody2D
var vidas = 5

#variables asociadas al nivel
var puntos_nivel = 0
var tiempo_nivel = 0
var items_recolectados = false

#variables asociadas al mundo
var puntos_totales = 0
var tiempos_de_niveles = {}
var puntos_de_niveles = {}
var nivel_actual = 1
var contador_items = 0
var llegue_a_la_meta = false
var contando_tiempo = false

func _process(delta: float) -> void:
	#uso para el tiempo en general
	if contando_tiempo:
		tiempo_nivel += delta
		tiempo_actualizado.emit(int(tiempo_nivel))

# funcion para reiniciar los niveles
func iniciar_nivel():
	puntos_nivel = 0
	tiempo_nivel = 0
	contador_items = 0
	items_recolectados = false
	llegue_a_la_meta = false
	contando_tiempo = true

# funciones auxiliares para validaciones
func enemigo_conectado(enemigo):
	if !enemigo.danio_al_player.is_connected(recibir_danio) or !enemigo.sumar_puntos_enemigo.is_connected(recibir_puntos):
		return true

func item_conectado(item):
	if !item.recolectar_items.is_connected(recolectar_item):
		return true

func meta_conectada(meta):
	if !meta.llegar_a_la_meta.is_connected(jugador_llego_a_la_meta):
		return true
	
#funciones para conectar las entidades
#---------------------------------------------------------------------------------------------------------------------------
func registrar_player(nuevo_player):
	player = nuevo_player
	player.perdi.connect(perder_juego)
	print("jugador registrado y conectado")

func conectar_items():
	for item in get_tree().get_nodes_in_group("item"):
		if item_conectado(item):
			item.sumar_puntos.connect(recibir_puntos)
			item.recolectar_items.connect(recolectar_item)

func conectar_enemigos():
	for enemigo in get_tree().get_nodes_in_group("enemigo"):
		if enemigo_conectado(enemigo):
			print("conectando al enemigo con el jugador")
			enemigo.danio_al_player.connect(recibir_danio)
			enemigo.sumar_puntos_enemigo.connect(recibir_puntos)

func conectar_meta():
	for meta in get_tree().get_nodes_in_group("meta"):
		if meta_conectada(meta):
			print("conectando la meta")
			meta.llegar_a_la_meta.connect(jugador_llego_a_la_meta)

#funciones para actualizar datos
func recibir_danio(danio, posicion_enemigo):
	player.recibir_danio(danio, posicion_enemigo)
	vidas = player.vida
	vidas_actualizadas.emit(vidas)

func recibir_puntos(cantidad):
	puntos_totales += cantidad
	puntos_nivel += cantidad
	actualizar_puntos.emit(puntos_nivel)
	
func contar_items():
	var items_en_nivel = 0
	for item in get_tree().get_nodes_in_group("item"):
		items_en_nivel += 1
	print("item del nivel: ",items_en_nivel)
	return items_en_nivel

func recolectar_item():
	contador_items += 1
	print("Items recodigos: ", contador_items)
	
	if contador_items >= contar_items():
		items_recolectados = true
		await get_tree().create_timer(1.0).timeout
		ganar_juego()

func jugador_llego_a_la_meta():
	llegue_a_la_meta = true
	print(llegue_a_la_meta)
	ganar_juego()

#funciones para manejar la HUD
func mostrar_hud():
	Hud.show()

func ocultar_hud():
	Hud.hide()

#funciones para ganar o perder
func ganar_juego():
	if items_recolectados or llegue_a_la_meta:
		contando_tiempo = false
		
		tiempos_de_niveles[nivel_actual] = tiempo_nivel
		puntos_de_niveles[nivel_actual] = puntos_nivel
		
		get_tree().paused = true
		var win = preload("res://src/scenes/Win/Win.tscn").instantiate()
		get_tree().current_scene.add_child(win)
		
func perder_juego():
	AudioManager.stop_music_level()
	get_tree().change_scene_to_file("res://src/scenes/Lose/Lose.tscn")
