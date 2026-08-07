extends CharacterBody2D

signal perdi

@onready var sprite = $Icon
@onready var disparo = $Marker2D
@onready var cam = $Camera2D


const BALA = preload("res://src/scenes/entities/Items/bala/bala.tscn")
const SPEED = 300.0

# variables export
@export var JUMP_VELOCITY = -400.0
@export var dash_speed = 500
@export var dash_timer = 0.0
@export var dash_duration = 0.1
@export var vida = 5
@export var golpe = 250.0
@export var duracion_del_golpe = 0.3

#tembleque de la camara
var shake = 20
var shake_tiempo = 0.0

#variables para el movimiento
var doble_jump = false
var is_dashing = false
var facing = 1
var tiempo_del_golpe = 0.0


func _ready() -> void:
	GameManager.registrar_player(self)
#core
func _physics_process(delta: float) -> void:
	
	if shake_tiempo > 0:
		shake_tiempo -= delta
		
		cam.offset = Vector2(
			randf_range(-shake, shake), randf_range(-shake, shake)
		)
	else :
		cam.offset = Vector2.ZERO
	
	if tiempo_del_golpe > 0:
		tiempo_del_golpe -= delta
		move_and_slide()
		return
	
	dash(delta)
	if not is_dashing:
		aplicar_gravedad(delta)
		saltar()
		movimiento()
		disparar()
	else:
		move_and_slide()

# mis funciones
func aplicar_gravedad(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta
		sprite.rotation += 360 * delta
	else:
		sprite.rotation = 0
func saltar():
	if Input.is_action_just_pressed("saltar") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		AudioManager.play_jump()
		doble_jump = true
	if Input.is_action_just_pressed("saltar") and not is_on_floor() and doble_jump==false:
		velocity.y = JUMP_VELOCITY
		AudioManager.play_jump()
		doble_jump=true

	if Input.is_action_just_pressed("saltar") and not is_on_floor() and doble_jump == true:
		velocity.y = JUMP_VELOCITY
		AudioManager.play_jump()
		doble_jump = false
func movimiento():
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
func dash(delta):
	# validacion para corte del dash
	if is_dashing:
		#imprimo solo para ver que se ejecuta
		print(is_dashing)
		# descuento el tiempo para terminar con el dash
		dash_timer -= delta
		if dash_timer <= 0:
			is_dashing = false
			velocity.x = 0
	
	# detectar el dash
	if Input.is_action_just_pressed("dash") and not is_dashing:
		# capturo para que lado se esta moviendo el player
		var direction = Input.get_axis("ui_left", "ui_right")
		
		if direction != 0:
			is_dashing = true
			dash_timer = dash_duration
			velocity.x = direction * dash_speed
			velocity.y = 0
	
	
	pass
func disparar():
	# funcion para disparar una bala
	if Input.is_action_just_pressed("disparar"):
		#aca guardo en una variable la instancia de la escena BALA 
		# basicamente la instancio en mi escena personaje
		# en el inicio la precargo para que no de error de carga
		var bala = BALA.instantiate()
		# aca uso la propiedad de la posicion y le paso la posicion de mi market2d
		bala.global_position = disparo.global_position
		#aca asigno el valor del input direccion para saber si mira a la derecha o izquierda
		var direction = Input.get_axis("ui_left", "ui_right")
		# valido la direccion y ejecuto asignando el valor a la variable facing
		if direction :
			facing = direction
		#aca asigno a la propiedad direction de la instancia de bala (escena BALA) el valor de facing
		bala.direction = facing
		# la direccion determina hacia donde se dispara la bala de godotin
		#este metodo obtiene la escena que se instancio y la agrega al arbol de escena como hijo del player
		get_tree().current_scene.add_child(bala)
func recibir_danio(danio, posicion_enemigo):
	# IMPEDIR QUE EL PLAYER SE MUEVA DURANTE EL GOLPE
	vida -= danio
	sacudir_camara()
	
	print("soy el player: ouch!")
	print("player: me quedan ", vida, " vidas")
	
	var direccion_del_golpe = sign(global_position.x - posicion_enemigo.x)
	
	velocity.x = direccion_del_golpe * golpe
	velocity.y = -150
	tiempo_del_golpe = duracion_del_golpe
	
	# quiero que al morir el personaje se congele todo el juego.
	if vida <= 0 :
		perdi.emit()
		print("perdi!")
		queue_free()
func sacudir_camara():
	shake_tiempo = 0.3
	pass
