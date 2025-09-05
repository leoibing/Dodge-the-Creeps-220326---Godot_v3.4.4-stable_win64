extends Area2D

signal hit

# Variáveis do jogador
export var speed = 400 # Velocidade do jogador, em pixels/segundo
var screen_size # Tamanho da tela de jogo

# Chamada quando o nodo entra em cena pela primeira vez
func _ready():
	screen_size = get_viewport_rect().size
	hide()

func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false

# chamada a cada frame de jogo. 'delta é o tempo passado entre o frame atual e o anterior.
func _process(delta):
	var velocity = Vector2() # O vetor de movimento do jogador
	# Se apertar a direção, adiciona/subtrai 1 ao valor atual de x/y no vetor velocity
	if Input.is_action_pressed("ui_right"):
		velocity.x += 1
	if Input.is_action_pressed("ui_left"):
		velocity.x -= 1
	if Input.is_action_pressed("ui_down"):
		velocity.y += 1
	if Input.is_action_pressed("ui_up"):
		velocity.y -= 1

	if velocity.length() > 0: # Checa se o comportamento do vetor velocity é maior que zero
		velocity = velocity.normalized() * speed # Normaliza o comprimento do vetor de movimento
		$AnimatedSprite.play() # Anima o jogador, pegando como referência o objeto filho AnimatedStrite
	else:
		$AnimatedSprite.stop() # Para a animação, caso o comprimento do vetor velocity seja igual a zero

	position += velocity * delta
	position.x = clamp(position.x, 0, screen_size.x)
	position.y = clamp(position.y, 0, screen_size.y)

	if velocity.x != 0:
		$AnimatedSprite.animation = "walk"
		$AnimatedSprite.flip_v = false
		if velocity.x < 0:
			$AnimatedSprite.flip_h = true
		else:
			$AnimatedSprite.flip_h = false
	elif velocity.y != 0:
		$AnimatedSprite.animation = "up"
		if velocity.y < 0:
			$AnimatedSprite.flip_v = false
		else:
			$AnimatedSprite.flip_v = true



func _on_Player_body_entered(body):
	hide()
	emit_signal("hit")
	$CollisionShape2D.set_deferred("disabled", true)
