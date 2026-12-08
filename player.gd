extends CharacterBody2D

# Configurações de movimento
@export var speed := 200.0
@export var jump_velocity := -400.0
@export var gravity := 1000.0
@export var max_fall_speed := 600.0  # Velocidade terminal para a queda
@onready var remote_transform := $remote as RemoteTransform2D
@onready var jump_sfx = $jump_sfx as AudioStreamPlayer

# Referência ao AnimatedSprite2D
var sprite : AnimatedSprite2D

# Referência à colisão
var collision_shape : CollisionShape2D

# Variáveis para controlar a passagem por baixo da plataforma
var can_pass_through : bool = false
var pass_through_timer : float = 0.0

signal player_has_died

func _ready():
	# Obtenha a referência ao AnimatedSprite2D e CollisionShape2D
	sprite = $AnimatedSprite2D
	collision_shape = $CollisionShape2D
	$AnimatedSprite2D.visible = true
	print("Player position:", global_position)
	# Inicialize as vidas do jogador
	Globals.player_life = max(Globals.player_life, 2)

func _process(delta):
	handle_movement(delta)
	handle_animations()
	handle_pass_through(delta)

func handle_movement(delta):
	# Controle de movimento horizontal
	velocity.x = 0
	if Input.is_action_pressed("move_right"):
		velocity.x += speed
		sprite.flip_h = false  # Virar o sprite para a direita
	elif Input.is_action_pressed("move_left"):
		velocity.x -= speed
		sprite.flip_h = true  # Virar o sprite para a esquerda

	# Controle de pulo
	if is_on_floor() and Input.is_action_just_pressed("move_up"):
		velocity.y = jump_velocity
		jump_sfx.play()
	
	# Aplica a gravidade e limita a velocidade de queda
	velocity.y += gravity * delta
	velocity.y = min(velocity.y, max_fall_speed)
	
	# Move o personagem
	move_and_slide()

func handle_animations():
	# Define as animações com base no estado atual
	if is_on_floor():
		if velocity.x == 0:
			sprite.play("idle")
		else:
			sprite.play("run")
	else:
		if velocity.y < 0:
			sprite.play("jump")
		else:
			sprite.play("fall")

func handle_pass_through(delta):
	# Controle de passagem por baixo da plataforma
	if can_pass_through and Input.is_action_pressed("move_down"):
		collision_shape.one_way_collision = false
		pass_through_timer += delta
		if pass_through_timer > 0.1:  # Tempo suficiente para passar por baixo
			collision_shape.one_way_collision = true
			can_pass_through = false
			pass_through_timer = 0.0

func _on_Area2D_body_entered(body):
	if body.is_in_group("player"):
		can_pass_through = true

func _on_Area2D_body_exited(body):
	if body.is_in_group("player"):
		can_pass_through = false

func player_jump():
	# Faz o player pular ao matar o inimigo
	velocity.y = jump_velocity

func _on_hurtbox_body_entered(body):
	if body.is_in_group("enemies"):
		Globals.player_life -= 1  # Reduz a vida do player
		Globals.player_life = max(Globals.player_life, 0)  # Garante que a vida não fique negativa
		
		if Globals.player_life <= 0:
			queue_free()  # Remove o player da cena se as vidas acabarem
			emit_signal("player_has_died")
		else:
			# Pode adicionar algum efeito de dano, animação ou invencibilidade temporária
			print("Player hit! Lives remaining: ", Globals.player_life)

func follow_camera(camera):
	var camera_path = camera.get_path()
	remote_transform.remote_path = camera_path

func _on_head_colision_body_entered(body):
	if body.has_method("break_sprite"):
		body.create_coin()
		body.break_sprite()
