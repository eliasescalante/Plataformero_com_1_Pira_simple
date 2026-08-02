extends Node2D

 
func _ready() -> void:
	GameManager.ocultar_hud()
	pass # Replace with function body.

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://src/scenes/Levels/Level_test/Level_test.tscn")
