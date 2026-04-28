extends Node

var chave_da_casa: bool=false
var chave_do_bau: bool=false
var indice :int = 0
var bau_aberto: bool = false 
var em_dialogo: bool = false 
var pegou_algo: bool = false
var item_que_pegou:String = "pegou chave da casa"
var lendo_mensagem_inicial: bool = true

@onready var label : Label = $"../segura_info/dialogos"
@onready var painel_dialogo = $"../segura_info/Dialogo" 

var perto_da_placa: bool = false 
var perto_do_bau: bool = false 
var perto_da_chave_bau: bool = false
var perto_da_chave_casa: bool = false
var perto_npc_loja: bool = false
var perto_caixa_correio: bool = false

func _ready() -> void:
	#MENSAGEM INICIAL DE JOGO
	em_dialogo = true
	Dados.interagindo = true
	painel_dialogo.show()
	label.show()
	label.text = "Vá para a caixa de correio, você tem uma mensagem importante!"
	#INICIAR O JOGO DEIXANDO INVISIVEL ALGUMAS COISAS E FRAMES 0
	$bau_simples/anima_bau.frame = 0
	$npc_loja/loja.visible = false
	$"../pegar_algo".visible = false
	
#PEGAR ITEM E SEUS ICONES POR ENQUANTO DINHEIRO, OVO E CHAVES
func pegando_item():
	var itens_icone ={
		"dinheiro":load("res://IMAGENS/MERCADO/coin.png"),
		"chave_da_casa":load("res://IMAGENS/CHAVES/key_big.png"),
		"chave_do_bau":load("res://IMAGENS/CHAVES/key_verde_big.png"),
		"pegou_ovo":load("res://IMAGENS/ANIMAIS/ovo.png")
	}
	
	#MOSTRA O ICONE DO ITME QUE PEGUEI
	if Textos.item_atual in itens_icone:
		$"../pegar_algo/TextureRect".texture= itens_icone[Textos.item_atual]
	
	$"../pegar_algo".visible=true
	$"../pegar_algo/item_pegado".text=str(Textos.item_que_pegou)
	await get_tree().create_timer(2.0).timeout
	$"../pegar_algo".visible=false

func _input(event: InputEvent) -> void:
	
#FECHAR A MENSAGEM INICIAL
	if Input.is_action_just_released("interagir") and lendo_mensagem_inicial == true:
		lendo_mensagem_inicial = false
		em_dialogo = false
		Dados.interagindo = false
		painel_dialogo.hide()
		label.hide()
		return
#INTERAÇÃO CAIXA DE CORREIO
	if Input.is_action_just_released("interagir") and perto_caixa_correio == true:
		
		if em_dialogo == false:
			em_dialogo = true
			Dados.interagindo = true 
			
			# Desliga o balãozinho quando começa a ler
			$"../Personagem/interacao".visible = false
			painel_dialogo.show()
			label.show()
			
			indice = 0
			label.text = Textos.dialogos_caixa_correio[indice] 
			
		else:
			if indice < Textos.dialogos_caixa_correio.size() - 1:
				indice += 1
				label.text = Textos.dialogos_caixa_correio[indice]
			else:
				# Quando o diálogo termina:
				em_dialogo = false
				Dados.interagindo = false
				painel_dialogo.hide()
				label.hide()
				
				$"../Personagem/interacao".visible = true
				$"../Personagem/interacao".play()
				
#INTERAÇÃO PLACA
	if Input.is_action_just_released("interagir") and perto_da_placa == true:
		
		if em_dialogo == false:
			em_dialogo = true
			Dados.interagindo = true 
			
			$"../Personagem/interacao".visible = false
			painel_dialogo.show()
			label.show()
			
			indice = 0
			label.text = Textos.dialogos_placa[indice]
			
		else:
			if indice < Textos.dialogos_placa.size() - 1:
				indice += 1
				label.text = Textos.dialogos_placa[indice]
			else:
				em_dialogo = false
				Dados.interagindo = false
				painel_dialogo.hide()
				label.hide()
				$"../Personagem/interacao".visible = true
				
#INTERAÇÃO ABRINDO BAU COM A CHAVE
	if Input.is_action_just_pressed("interagir") and perto_do_bau == true and bau_aberto == false:
		$bau_simples/anima_bau.play("bau")
		bau_aberto = true
		Textos.item_que_pegou = "pegou 10 moedas"
		Textos.item_atual = "dinheiro"
		Dados.dinheiro +=10
		$npc_loja/loja/mostra_dinheiro.text=str(Dados.dinheiro)
		$"../Personagem/interacao".visible = false
		chave_do_bau = false
		pegando_item()
		
#INTERAÇÃO PEGANDO CHAVE DO BAU
	if Input.is_action_just_released("interagir") and perto_da_chave_bau == true:
		chave_do_bau = true
		Textos.item_que_pegou = "pegou chave do bau"
		Textos.item_atual = "chave_do_bau"
		
		# Desliga o balãozinho na hora que pega
		$"../Personagem/interacao".visible = false
		
		pegando_item()
		$chave_bau.queue_free()
		
#INTERAÇÃO NPC LOJA
	if Input.is_action_just_released("interagir") and perto_npc_loja == true and $npc_loja/loja.visible == false:
		
		if em_dialogo == false:
			em_dialogo = true
			Dados.interagindo = true
			
			$"../Personagem/interacao".visible = false
			painel_dialogo.visible = true
			label.visible = true
			
			indice = 0
			label.text = Textos.dialogos_npc[indice] 
			
		else:
			if indice < Textos.dialogos_npc.size() - 1:
				indice += 1
				label.text = Textos.dialogos_npc[indice]
			else:
				
				em_dialogo = false
				painel_dialogo.visible = false
				label.visible = false
				
				$npc_loja/loja.visible = true
				$npc_loja/loja/mostra_dinheiro.text = str(Dados.dinheiro)
				
#INTERAÇÃO PEGANDO CHAVE DA CASA
	if Input.is_action_just_released("interagir") and perto_da_chave_casa == true:
		chave_da_casa = true
		Textos.item_que_pegou = "pegou a chave da casa"
		Textos.item_atual = "chave_da_casa"
		
		$"../Personagem/interacao".visible = false
		pegando_item()
		$chave_casa.queue_free()

#PERTO DA PLACA ANIMAÇÃO
func _on_placa_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_da_placa = true
		$"../Personagem/interacao".play()
		$"../Personagem/interacao".visible = true
		
#SAINDO DA PLACA ANIMAÇÃO
func _on_placa_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_da_placa = false
		em_dialogo = false
		painel_dialogo.hide()
		label.hide()
		$"../Personagem/interacao".visible = false
		
#ENTRANDO DA CASA "SEM INTERAÇÃO"
func _on_porta_casa_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem") and chave_da_casa == true:
		$"../Personagem".position = $"../dentro_da_casa/local_casa".global_position
		$"../dentro_da_casa/camera_dentro_casa".make_current()
		
#SAINDO DA CASA "SEM INTERAÇÃO"
func _on_porta_saindo_casa_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		$"../Personagem".position = $"../cenario/local_fora_casa".global_position
		$"../Personagem/Camera2D".make_current()
		
#PERTO CHAVE DA CASA
func _on_chave_casa_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_da_chave_casa = true
		$"../Personagem/interacao".play()
		$"../Personagem/interacao".visible = true
		
#SAINDO DA CHAVE DA CASA
func _on_chave_casa_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_da_chave_casa = false
		# Esconde o balão ao sair de perto
		$"../Personagem/interacao".visible = false
		
#PERTO DO BAU
func _on_bau_simples_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem") and chave_do_bau == true:
		perto_do_bau = true
		$"../Personagem/interacao".visible = true
		
#SAINDO DO BAU
func _on_bau_simples_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_do_bau = false
		
		if bau_aberto == true:
			$bau_simples/anima_bau.play_backwards("bau")
			bau_aberto = false
		$"../Personagem/interacao".visible = false
		
#PERTO DA CHAVE DO BAU
func _on_chave_bau_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_da_chave_bau = true
		$"../Personagem/interacao".play()
		$"../Personagem/interacao".visible = true
		
#SAINDO DA PERTO CHAVE DO BAU
func _on_chave_bau_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_da_chave_bau = false
		$"../Personagem/interacao".visible = false
		
#OVO "SÓ PASSAR POR CIMA"
func _on_ovo_body_exited(body: Node2D) -> void:
	
	if body.is_in_group("personagem"):
		$"../ovo".hide()
		$"../ovo/CollisionShape2D".call_deferred("set_disabled",true)
		Textos.item_que_pegou = "pegou um ovo de galinha"
		Textos.item_atual = "pegou_ovo"
		pegando_item()
		await get_tree().create_timer(3.0).timeout
		$"../ovo/CollisionShape2D".call_deferred("set_disabled",false)
		$"../ovo".position = $"../animais/galinha".position
		$"../ovo".show()
		
#PERTO DO NPC LOJA
func _on_npc_loja_body_entered(body: Node2D) -> void:
	
		if body.is_in_group("personagem"):
			perto_npc_loja = true
			$"../Personagem/interacao".visible = true

#SAINDO DE PERTO NPC DA LOJA
func _on_npc_loja_body_exited(body: Node2D) -> void:
	
		if body.is_in_group("personagem"):
			perto_npc_loja = false
			$"../Personagem/interacao".visible = false
			$npc_loja/loja.visible = false
			
#BOTAO DE COMPRAR TOMATE NO NPC
func _on_botao_compra_tomate_pressed() -> void:
	if Dados.dinheiro >= 10:
		Dados.dinheiro -=10
		Dados.semente_tomate +=1
	if Dados.dinheiro <= 0:
		Dados.dinheiro = 0
	$npc_loja/loja/mostra_dinheiro.text=str(Dados.dinheiro)
	
#BOTAO DE COMPRAR MILHO NO NPC
func _on_botao_compra_milho_pressed() -> void:
	if Dados.dinheiro >= 15:
		Dados.dinheiro -=15
		Dados.semente_milho +=1
	if Dados.dinheiro <= 0:
		Dados.dinheiro = 0
	$npc_loja/loja/mostra_dinheiro.text=str(Dados.dinheiro)

#BOTAO FECHAR LOJA DO NPC
func _on_botao_fechar_loja_pressed() -> void:
	$npc_loja/loja.visible = false
	perto_npc_loja = false
	Dados.interagindo = false

#BOTAO DE VENDA TOMATE NO NPC
func _on_botao_venda_tomate_pressed() -> void:
	if Dados.tomate >= 1:
		Dados.dinheiro +=8
		Dados.tomate -=1 
	$npc_loja/loja/mostra_dinheiro.text=str(Dados.dinheiro)
	
#BOTAO DE VENDE DE MILHO NO NPC
func _on_botao_venda_milho_pressed() -> void:
	if Dados.milho >= 1:
		Dados.dinheiro +=12
		Dados.milho -=1
	$npc_loja/loja/mostra_dinheiro.text=str(Dados.dinheiro)

#PERTO CAIXA DE CORREIO
func _on_caixa_correio_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_caixa_correio = true
		$"../Personagem/interacao".play()
		$"../Personagem/interacao".visible = true
		
#SAINDO CAIXA DE CORRERIO
func _on_caixa_correio_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_caixa_correio = false
		em_dialogo = false
		painel_dialogo.hide()
		label.hide()
		$"../Personagem/interacao".visible = false
