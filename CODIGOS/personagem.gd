extends CharacterBody2D

@onready var anima = $anima
var speed: int = 125

#VARIAVEL PADRÃO ELE COMEÇA "OLHANDO PARA BAIXO"
var ultima_direcao: Vector2 = Vector2(0, 1)

func _physics_process(delta: float) -> void:
	
	#TRAVA SE ESTIVER INTERAGINDO
	if Dados.interagindo == true:
		velocity = Vector2.ZERO
		move_and_slide()
		return 
		
	#DIREÇÕES
	var direction = Input.get_vector("esquerda", "direita", "cima", "baixo")
		
	#ATUALIZA DIREÇÃOS
	if direction != Vector2.ZERO:
		ultima_direcao = direction
		#NORMALIZADOR PARA QUE NÃO CORRA MAIS NA DIAGONAL
		direction = direction.normalized() 
	
	#MOVIMENTAÇÃO PERSONAGEM
	velocity = (direction * speed)
	move_and_slide()
	
	#CONTROLE DAS ANIMAÇÕES DE MOVIMENTAÇÃO
	if direction != Vector2.ZERO:
		#ANDANDO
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
		#PARADO
		anima.play("stop") 
		anima.stop()
		
		if ultima_direcao.y > 0:
			anima.frame = 0
			
		elif ultima_direcao.y < 0:
			anima.frame = 2
			
		elif ultima_direcao.x > 0:
			anima.flip_h = false
			anima.frame = 1
			
		elif ultima_direcao.x < 0:
			anima.flip_h = true
			anima.frame = 1
