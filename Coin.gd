extends Node2D

signal collected
@export var spin_speed : float = 1.0
var coins := 1

@onready var coin_collect = $Area2D/coin_collects as AudioStreamPlayer
func _ready():
	$Area2D.connect("body_entered", Callable(self, "_on_area_2d_body_entered"))

func _on_area_2d_body_entered(body):
	if body.is_in_group("player"):
		emit_signal("collected")
		Globals.coins += coins
		print("Coins collected:", Globals.coins)
		queue_free()

