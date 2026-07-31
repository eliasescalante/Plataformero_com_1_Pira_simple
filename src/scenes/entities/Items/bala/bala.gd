extends Area2D

signal impacto(danio)

#uso export para modificar l velocidad
@export var speed = 700
@export var danio = 1

# inicializo direction
var direction = 1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# aca solo me muevo hacia donde diga la direction en linea recta
	position.x += direction * speed * delta



func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	#si la bala sale del viewport se lanza la señal y se destruye la escena de bala
	queue_free()
	pass # Replace with function body.


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemigo"):
		impacto.connect(body.recibir_danio)
		impacto.emit(danio)
		queue_free()
		pass
	pass # Replace with function body.
