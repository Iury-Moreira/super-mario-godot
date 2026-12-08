extends Control


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_start_btn_pressed():
	get_tree().change_scene_to_file("res://map.tscn")


func _on_credits_btn_pressed():
	var credits = AcceptDialog.new()
	credits.title = "CREDITS"
	credits.dialog_text = "SUPER MARIO - GODOT EDITION\n\nDevelopment: Iury Moreira\nEngine: Godot 4.2\nLanguage: GDScript\n\nOriginal characters and franchise: Nintendo\n\nEducational Fan Project"
	credits.ok_button_text = "BACK"
	add_child(credits)
	credits.confirmed.connect(credits.queue_free)
	credits.canceled.connect(credits.queue_free)
	credits.popup_centered(Vector2i(480, 320))


func _on_quit_btn_pressed():
	get_tree().quit()
