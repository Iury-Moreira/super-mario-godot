extends Node2D

signal collected
@export var spin_speed : float = 1.0
var coins := 2

@onready var coin_collect = $Area2D/coin_collect as AudioStreamPlayer


func _ready():
	$Area2D.connect("body_entered", Callable(self, "_on_area_2d_body_entered"))
	add_to_group("coins")

func _on_area_2d_body_entered(body):
	if body.is_in_group("player"):
		if coin_collect:
			coin_collect.play()
		else:
			print("Erro: coin_collect é null no momento da coleta")
		emit_signal("collected")
		Globals.coins += coins
		queue_free()
		
