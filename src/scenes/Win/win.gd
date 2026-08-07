extends CanvasLayer

@onready var Label_tiempo = $Panel/VBoxContainer/HBoxContainer/Tiempo
@onready var Label_puntos = $Panel/VBoxContainer/HBoxContainer/Puntos
@onready var Label_nivel = $Panel/VBoxContainer/HBoxContainer/Nivel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var tiempo = int(GameManager.tiempos_de_niveles[GameManager.nivel_actual])
	var puntos = GameManager.puntos_de_niveles[GameManager.nivel_actual]
	
	Label_nivel.text = "Nivel: " + str(GameManager.nivel_actual)
	Label_puntos.text = "Puntos: " + str(puntos)
	Label_tiempo.text = "Tiempo: " + str(tiempo) + " s"
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
