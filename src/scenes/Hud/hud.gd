extends CanvasLayer

@onready var Label_vidas = $Panel/MarginContainer/HBoxContainer/HBox_Vidas/Label_vidas
@onready var Label_puntos = $Panel/MarginContainer/HBoxContainer/HBox_Puntos/Label_puntos
@onready var Label_tiempo = $Panel/MarginContainer/HBoxContainer/HBox_Tiempo/Label_tiempo


func _ready() -> void:
	GameManager.vidas_actualizadas.connect(actualizar_vidas)
	GameManager.actualizar_puntos.connect(actualizar_puntos_hud)
	GameManager.tiempo_actualizado.connect(actualizar_tiempo)
	# muestro las vidas iniciales
	actualizar_vidas(GameManager.vidas)

func actualizar_vidas(vidas):
	Label_vidas.text = str(vidas)

func actualizar_puntos_hud(puntos_nivel):
	Label_puntos.text = str(puntos_nivel)

func actualizar_tiempo(segundos):
	var minutos = int(segundos) / 60
	var segundos_restantes = int(segundos) % 60
	Label_tiempo.text = "%02d:%02d" % [minutos, segundos_restantes]
	 
