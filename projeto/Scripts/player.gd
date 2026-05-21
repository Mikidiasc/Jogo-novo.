extends CharacterBody2D

const SPEED = 150.0

# Referência ao nó de animação
@onready var _animated_sprite = $AnimatedSprite2D

func _physics_process(_delta):
	# 1. CAPTURA OS BOTÕES (WASD e Setas)
	var input_direction = get_custom_input_direction()
	
	# 2. APLICA A VELOCIDADE USANDO A FÍSICA OFICIAL (Para respeitar colisões)
	if input_direction:
		velocity = input_direction * SPEED
	else:
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)

	# move_and_slide faz o corpo mover-se e deslizar pelas paredes automaticamente
	move_and_slide()
	
	# 3. GERE AS ANIMAÇÕES BASEADO NO MOVIMENTO
	update_animations(input_direction)

# Função para mapear as teclas WASD e Setas sem erros de inversão
func get_custom_input_direction() -> Vector2:
	var direction = Vector2.ZERO
	
	# Eixo Horizontal (Esquerda / Direita)
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		direction.x -= 1
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		direction.x += 1
		
	# Eixo Vertical (Cima / Baixo)
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		direction.y -= 1
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		direction.y += 1
		
	# Normaliza o vetor para evitar que ande mais rápido na diagonal
	return direction.normalized()

# Função que decide se toca a animação "walk" ou "idle"
func update_animations(direction: Vector2):
	if direction != Vector2.ZERO:
		# Se houver movimento, toca a animação de caminhada
		_animated_sprite.play("walk")
		
		# CORRIGIDO: Mudado para > 0 para espelhar corretamente quando vai para a direita
		if direction.x != 0:
			_animated_sprite.flip_h = direction.x > 0
	else:
		# Se estiver parado, toca a animação de repouso
		_animated_sprite.play("idle")
