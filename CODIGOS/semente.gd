extends Area2D

var perto_do_item: bool = false
var em_dialogo: bool = false
var pode_pegar: bool = false # <--- 1. A NOSSA NOVA TRAVA COMEÇA BLOQUEADA
var indice: int = 0

@onready var label: Label = $"../../segura_info/dialogos"
@onready var painel_dialogo = $"../../segura_info/Dialogo"

func _ready() -> void:
	pass

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_do_item = true
		
		$"../../Personagem/interacao".visible = true
		$"../../Personagem/interacao".play("interrogacao")

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_do_item = false
		em_dialogo = false
		Dados.interagindo = false
		
		painel_dialogo.hide()
		label.hide()
		$"../../Personagem/interacao".visible = false

func _input(event: InputEvent) -> void:
	
	# ==========================================
	# ABRIR E PASSAR O DIÁLOGO (Botão Espaço)
	# ==========================================
	if Input.is_action_just_released("ui_accept") and perto_do_item == true:
		
		if em_dialogo == false:
			em_dialogo = true
			Dados.interagindo = true
			
			$"../../Personagem/interacao".visible = false
			painel_dialogo.show()
			label.show()
			
			indice = 0
			label.text = Textos.dialogos[indice]
			
		else:
			if indice < Textos.dialogos.size() - 1:
				indice += 1
				label.text = Textos.dialogos[indice]
				
			else:
				em_dialogo = false 
				Dados.interagindo = false
				pode_pegar = true # <--- 2. AQUI A GENTE DESTrANCA O BOTÃO DE PEGAR!
				
				painel_dialogo.hide()
				label.hide()
				$"../../Personagem/interacao".visible = true
				$"../../Personagem/interacao".play("interrogacao")


	# ==========================================
	# SÓ PEGAR A SEMENTE (Botão Interagir)
	# ==========================================
	# <--- 3. ADICIONAMOS O "and pode_pegar == true" NESTA LINHA:
	if Input.is_action_just_pressed("interagir") and perto_do_item == true and pode_pegar == true:
		Dados.semente_tomate += 1
		Dados.interagindo = false
		
		painel_dialogo.hide()
		label.hide()
		$"../../Personagem/interacao".visible = false
		
		queue_free()
