extends CanvasLayer

@onready var color_rect = $color_rect

func _ready():
	show_new_scene()

func change_scene(path, delay = 1):
	var scene_transition = get_tree().create_tween()
	scene_transition.tween_property(color_rect, "threshold", 1.0, 0.5).set_delay(delay)
	await scene_transition.finished

	var result = get_tree().change_scene_to_file(path)
	if result != OK:
		print("Erro ao mudar de cena: ", result, " para o caminho: ", path)
	else:
		print("Cena mudada com sucesso para: ", path)

func show_new_scene():
	var show_transition = get_tree().create_tween()
	show_transition.tween_property(color_rect, "threshold", 0.0, 0.5).from(1.0)
