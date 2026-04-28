extends Node2D

var tomate =preload("res://CENAS/tomate.tscn")
var milho  =preload("res://CENAS/milho.tscn")
var grid_size:int = 16
var pode_plantar:bool = false

#MUDA A OPÇÃO DE PLANTAR
var itens := ["nada_selecionado","tomate","milho"]
var index := 0
var item_atual := "nada_selecionado"

func _ready() -> void:
	
	$"musica e sons/tema_principal".play()
	#$segura_info/Dialogo.visible = false
	#$segura_info/dialogos.visible = false
	$Personagem/interacao.visible = false
	$Personagem/tomate.visible = false
	$Personagem/milho.visible = false
	
	
	#DEIXA O OVO EM POSIÇÕES "ALEATÓRIAS" 
	var aleatorio = randi_range(1,3)

	if aleatorio == 1:
		$ovo.position=Vector2(509,333)
	if aleatorio == 2:
		$ovo.position=Vector2(497,369)
	if aleatorio == 3:
		$ovo.position=Vector2(440,335)
		
	$ovo.show()

func _input(event: InputEvent) -> void:
	
	#INTERAÇÃO PARA PLANTAR SEMENTE DE TOMATE E VER SE O LOCAL É PERMITIDO
	if Input.is_action_just_pressed("ui_accept") and item_atual == "tomate" and Dados.semente_tomate >= 1 and pode_plantar == true and Dados.por_cima_da_planta == false:
		
		Dados.semente_tomate -= 1
		var instance = tomate.instantiate()
		add_child(instance)
		instance.position = $Personagem.position.snapped(Vector2(grid_size, grid_size))
		
	#INTERAÇÃO PARA PLANTAR SEMENTE DE MILHO E VER SE O LOCAL É PERMITIDO
	if Input.is_action_just_pressed("ui_accept") and item_atual == "milho" and Dados.semente_milho >= 1 and pode_plantar == true and Dados.por_cima_da_planta == false:
		
		Dados.semente_milho -= 1
		var instance = milho.instantiate()
		add_child(instance)
		instance.position = $Personagem.position.snapped(Vector2(grid_size, grid_size))
	
	#INTERAÇÃO PARA "MOSTRAR" O ITEM ATUAL
	if Input.is_action_just_released("mudar_de_item") and Dados.interagindo == false:
		index = (index + 1) % itens.size()
		item_atual = itens[index]
		print(item_atual)
		
		if item_atual == "tomate":
			$Personagem/tomate.visible = true
			$Personagem/milho.visible = false
			
		if item_atual == "milho":
			$Personagem/milho.visible = true
			$Personagem/tomate.visible = false

		
		if item_atual == "nada_selecionado":
			$Personagem/milho.visible = false
			$Personagem/tomate.visible = false
			
#DENTRO DA AREA DE PLANTIO	
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		pode_plantar = true

#FORA DA AREA DE PLANTIO
func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		pode_plantar = false
