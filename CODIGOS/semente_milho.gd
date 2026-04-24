extends Area2D

var perto_do_item :bool = false

func _ready() -> void:
	pass 

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		# 1. MOSTRA A INTERAÇÃO (Animação de interrogação)
		$"../../Personagem/interacao".show()
		$"../../Personagem/interacao".play("interrogacao")
		
		# Esconde o que o personagem estiver segurando para focar na interação
		$"../../Personagem/tomate".hide()
		$"../../Personagem/milho".hide()
		
		perto_do_item = true
		Dados.interagindo = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		# 2. ESCONDE A INTERAÇÃO AO SAIR DE PERTO
		$"../../Personagem/interacao".hide()
		
		perto_do_item = false
		Dados.interagindo = false
	
func _input(event: InputEvent) -> void:
	# 3. COLETA DIRETA (Sem diálogo, apenas o botão de interagir)
	if Input.is_action_just_pressed("interagir") and perto_do_item == true:
		Dados.semente_milho += 1
		Dados.interagindo = false
		
		# Limpa a animação antes da semente sumir do mundo
		$"../../Personagem/interacao".hide()
		
		queue_free()
