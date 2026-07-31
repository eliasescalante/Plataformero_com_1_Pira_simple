extends Area2D

signal sumar_puntos(cantidad)

@onready var particulas = $GPUParticles2D
@onready var cuadradito = $ColorRect

@export var puntos = 10

var recolectado = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if recolectado:
			return
	
	if body.is_in_group("player"):
		recolectado = true
		
		sumar_puntos.emit(puntos)
		
		print("entro el personaje")
		cuadradito.hide()
		particulas.restart()
		particulas.emitting = true
		await particulas.finished
		queue_free()
	pass # Replace with function body.
