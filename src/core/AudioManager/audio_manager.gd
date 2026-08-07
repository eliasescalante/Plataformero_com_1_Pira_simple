extends Node

@onready var jump = $SFX/jump
@onready var coin = $SFX/coin
@onready var level = $Music/level

func play_jump():
	jump.play()

func play_coin():
	coin.play()

func play_music_level():
	level.play()

func stop_music_level():
	level.stop()
