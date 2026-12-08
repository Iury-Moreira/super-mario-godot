extends CanvasLayer

@onready var coin_label = $coin_label

var coins : int = 0  # Contador de moedas

func _ready():
	print("HUD ready")  # Confirma que o método _ready() é chamado
	update_coin_label()
	
	# Conecta ao sinal de moedas coletadas
	for coin in get_tree().get_nodes_in_group("coins"):
		coin.connect("collected", Callable(self, "_on_coin_collected"))

func _on_coin_collected():
	print("Coin collected!")  # Confirma que a função é chamada
	coins += 1
	update_coin_label()

func update_coin_label():
	coin_label.text = str(coins)
