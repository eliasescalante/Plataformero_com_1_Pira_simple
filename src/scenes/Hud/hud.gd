extends CanvasLayer

@onready var Label_vidas = $Panel/MarginContainer/HBoxContainer/HBox_Vidas/Label_vidas
@onready var Label_puntos = $Panel/MarginContainer/HBoxContainer/HBox_Puntos/Label_puntos
@onready var Label_tiempo = $Panel/MarginContainer/HBoxContainer/HBox_Tiempo/Label_tiempo

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.vidas_actualizadas.connect(actualizar_vidas)
	
	# muestro las vidas iniciales
	actualizar_vidas(GameManager.vidas)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func actualizar_vidas(vidas):
	Label_vidas.text = str(vidas)
	pass
