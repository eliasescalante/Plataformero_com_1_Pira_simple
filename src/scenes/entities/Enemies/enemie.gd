extends CharacterBody2D

#defini mi señal personal dentro del enemigo
signal danio_al_player(cantidad, posicion_enemigo)
signal sumar_puntos_enemigo(puntos)

# precargo los dos nodos que voy a usar
@onready var ray_cast = $RayCast2D
# este no lo use todavia lo tienen de tarea para validar el patrullaje con 2 raycast
@onready var ray_cast2 = $RayCast2D2

@export var danio = 1
@export var vida = 5
@export var puntos_enemigo = 5

const SPEED = 50.0
const JUMP_VELOCITY = -400.0

var direction = 1.0 #derecha

func _ready() -> void:
	add_to_group("enemigo")

func _physics_process(delta: float) -> void:
	patrullar()
	move_and_slide()

func patrullar():
	# patrulla usando ray_Cast2D
	if direction > 0 and (not ray_cast2.is_colliding() or is_on_wall()):
		cambiar_direccion()
	elif direction < 0 and (not ray_cast.is_colliding() or is_on_wall()):
		cambiar_direccion()

	velocity.x = direction * SPEED
	pass

func cambiar_direccion():
	# cambiar direccion de la variable direction para cambiar el sentido del movimiento
	direction *= -1.0

func recibir_danio(danio):
	vida -= danio
	print("enemigo dice: ouch!", vida, " me quedan")
	if vida <=0:
		sumar_puntos_enemigo.emit(puntos_enemigo)
		queue_free()

#señal
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		danio_al_player.emit(danio, global_position)
