extends Area2D

var is_active = false
@onready var anim = $anim
@onready var marker_2d = $Marker2D

func _on_body_entered(body):
	if body.is_in_group("player") and !is_active:
		activate_checkpoint()
		is_active = true

func activate_checkpoint():
	Globals.current_checkpoint = marker_2d
	print("Checkpoint ativado na posição:", marker_2d.global_position)
	anim.play("raising")

func _on_anim_animation_finished():
	if anim.animation == "raising":
		anim.play("check")
