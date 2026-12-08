extends Node2D

@onready var hud : CanvasLayer = $HUD
@onready var player_scene = preload("res://player.tscn")
@onready var player := $Player as CharacterBody2D
@onready var camera := $camera as Camera2D
@onready var control = $HUD/Control
@onready var coin_collect = $coin_collect as AudioStreamPlayer

var initial_player_position : Vector2

func _ready():
	Globals.player = player
	Globals.player.follow_camera(camera)
	Globals.player.player_has_died.connect(game_over)
	Globals.coins = 0
	control.time_is_up.connect(game_over)
	
	initial_player_position = player.global_position

	for coin in get_tree().get_nodes_in_group("coins"):
		coin.connect("collected", Callable(self, "_on_coin_collected"))

func _on_coin_collected():
	coin_collect.play()

func reload_game():
	await get_tree().create_timer(1.0).timeout
	# Instanciar o novo jogador
	var new_player = player_scene.instantiate()
	add_child(new_player)
	Globals.player = new_player
	# Garantir que o jogador seja visível e reposicionar
	Globals.player.visible = true
	Globals.player.follow_camera(camera)
	Globals.player.player_has_died.connect(game_over)
	Globals.coins = 0
	# Usar o checkpoint para respawnar o jogador
	respawn_player()
func game_over():
	await get_tree().create_timer(0.1).timeout  # Aguarde um breve momento antes de trocar de cena
	get_tree().change_scene_to_file("res://game_over.tscn")

func respawn_player():
	if Globals.current_checkpoint != null:
		# Calcula a nova posição acima do checkpoint
		var respawn_position = Globals.current_checkpoint.global_position

		Globals.player.global_position = respawn_position
	else:
		Globals.player.global_position = initial_player_position

	Globals.player.show()  # Certifique-se de que o jogador está visível
