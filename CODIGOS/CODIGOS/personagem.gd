extends CharacterBody2D

@onready var anima = $anima
var speed: int = 125

# Criamos a memória! Por padrão, ele começa olhando para baixo (y = 1)
var ultima_direcao: Vector2 = Vector2(0, 1)

func _physics_process(delta: float) -> void:
	
	# 1. PEGA A DIREÇÃO (Livre para diagonais)
	var direction = Input.get_vector("esquerda", "direita", "cima", "baixo")
		
	# 2. ATUALIZA A MEMÓRIA E NORMALIZA
	if direction != Vector2.ZERO:
		ultima_direcao = direction
		# O normalized() garante que ele não corra mais rápido na diagonal
		direction = direction.normalized() 
	
	# 3. MOVER O PERSONAGEM
	velocity = (direction * speed)
	move_and_slide()
	
	# ==============================
	# 4. CONTROLE DE ANIMAÇÕES
	# ==============================
	if direction != Vector2.ZERO:
		# --- ELE ESTÁ ANDANDO ---
		# Esquerda e Direita vêm primeiro para ter prioridade visual na diagonal
		if Input.is_action_pressed("direita"):
			anima.flip_h = false
			anima.play("walk") 
			
		elif Input.is_action_pressed("esquerda"):
			anima.flip_h = true
			anima.play("walk") 
			
		elif Input.is_action_pressed("cima"):
			anima.play("up")   
			
		elif Input.is_action_pressed("baixo"):
			anima.play("down") 
			
	else:
		# --- ELE ESTÁ PARADO ---
		anima.play("stop") # Toca a animação base
		anima.stop()       # Congela imediatamente para não piscar outros frames
		
		# Agora ele olha para a memória para decidir o frame exato:
		if ultima_direcao.y > 0:
			# Estava indo para baixo
			anima.frame = 0
			
		elif ultima_direcao.y < 0:
			# Estava indo para cima
			anima.frame = 2
			
		elif ultima_direcao.x > 0:
			# Estava indo para a direita
			anima.flip_h = false
			anima.frame = 1
			
		elif ultima_direcao.x < 0:
			# Estava indo para a esquerda
			anima.flip_h = true
			anima.frame = 1
