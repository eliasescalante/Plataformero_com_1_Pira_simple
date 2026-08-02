extends Area2D

signal sumar_puntos(cantidad)
signal recolectar_items

@onready var particulas = $GPUParticles2D
@onready var cuadradito = $ColorRect

@export var puntos = 10

var recolectado = false

func _on_body_entered(body: Node2D) -> void:
	if recolectado:
			return
	
	if body.is_in_group("player"):
		recolectado = true
		sumar_puntos.emit(puntos)
		recolectar_items.emit()
		
		print("entro el personaje")
		cuadradito.hide()
		particulas.restart()
		particulas.emitting = true
		await particulas.finished
		queue_free()
