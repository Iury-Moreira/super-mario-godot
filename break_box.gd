extends CharacterBody2D

const box_pieces = preload("res://box_pieces.tscn")
const coin_instance = preload("res://coin_rigid.tscn")

@export var pieces : PackedStringArray
@export var hitpoints := 1
@onready var spawn_coin = $spawn_coin as Marker2D
@onready var break_sound = $break_sound as AudioStreamPlayer  # Adiciona um AudioStreamPlayer para o som de quebra

var impulse := 200

func break_sprite():
	for i in range(pieces.size()):
		var piece_instance = box_pieces.instantiate()
		get_parent().add_child(piece_instance)
		piece_instance.get_node("texture").texture = load(pieces[i])
		piece_instance.global_position = global_position
		if piece_instance is RigidBody2D:
			piece_instance.apply_impulse(Vector2.ZERO, Vector2(randi_range(-impulse, impulse), randi_range(-impulse, -impulse * 2)))
	
	# Toca o som de quebra
	if break_sound:
		break_sound.play()
	else:
		print("Erro: break_sound é null no momento da quebra")
	
	# Libere o nó original depois de adicionar as peças
	queue_free()
		
func create_coin():
	call_deferred("_create_coin")

func _create_coin():
	var coin = coin_instance.instantiate()
	get_parent().add_child(coin)
	coin.global_position = spawn_coin.global_position
	if coin is RigidBody2D:
		# Aplica um impulso maior para que a moeda salte mais alto e para o lado
		coin.apply_impulse(Vector2.ZERO, Vector2(randi_range(-100, 100), -500))
	else:
		print("A moeda não é um RigidBody2D.")
