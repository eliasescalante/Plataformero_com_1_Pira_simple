extends Area2D

@onready var ani = $AnimatedSprite2D
@export var destino : Marker2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ani.play("idle")
	pass # Replace with function body.

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.global_position = destino.global_position
