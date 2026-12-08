extends CharacterBody2D

@export var speed := 50
@export var shell_speed := 100
@export var shell_duration := 3.0  # Tempo que ele permanece na concha antes de sair
@export var gravity := 500  # Valor da gravidade, ajuste conforme necessário

var in_shell := false
var direction := 1  # 1 para direita, -1 para esquerda
var shell_timer : Timer
var animated_sprite : AnimatedSprite2D  # Referência para o AnimatedSprite2D
var was_hit := false  # Flag para verificar se foi atingido

func _ready():
	# Inicializa o Timer para o tempo da concha
	shell_timer = Timer.new()
	add_child(shell_timer)
	shell_timer.wait_time = shell_duration
	shell_timer.one_shot = true
	shell_timer.connect("timeout", Callable(self, "_on_shell_timer_timeout"))

	# Inicializa a referência ao AnimatedSprite2D
	animated_sprite = $AnimatedSprite2D

	# Começa com a animação de andar
	animated_sprite.play("run")

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta
		
	# Controla a direção da animação, espelhando corretamente
	if animated_sprite:
		animated_sprite.flip_h = direction < 0
	
	# Verifica se está no chão para gerenciar as animações
	if is_on_floor():
		if velocity.x == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	
	# Controla a velocidade dependendo do estado (em concha ou não)
	if not in_shell:
		velocity.x = direction * speed
	else:
		velocity.x = direction * shell_speed

	move_and_slide()

	# Se foi atingido, não altera a direção ao colidir com a parede
	if not was_hit and is_on_wall():
		direction *= -1

func _on_collision_with_player(player):
	if not in_shell:
		enter_shell()
	else:
		# Lógica para quando o jogador interage com o Koopa na concha
		Globals.score += 100
		queue_free()  # Remove o Koopa da cena, por exemplo

		# Marca que foi atingido para evitar a inversão de direção
		was_hit = true

func enter_shell():
	in_shell = true
	animated_sprite.play("shell")
	shell_timer.start()

func _on_shell_timer_timeout():
	in_shell = false
	animated_sprite.play("run")
	shell_speed = speed  # Volta ao estado normal
	was_hit = false  # Reseta a flag ao sair da concha
