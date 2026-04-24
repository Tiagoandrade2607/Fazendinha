extends Node

var chave_da_casa: bool=false
var chave_do_bau: bool=false
var indice :int = 0
var bau_aberto: bool = false 
var em_dialogo: bool = false 

@onready var label : Label = $"../segura_info/dialogos"
@onready var painel_dialogo = $"../segura_info/Dialogo" 

var perto_da_placa: bool = false 
var perto_do_bau: bool = false 
var perto_da_chave_bau: bool = false


func _ready() -> void:
	$bau_simples/anima_bau.frame = 0
	
func _process(delta: float) -> void:
	pass

func _input(event: InputEvent) -> void:
	
	if Input.is_action_just_released("ui_accept") and perto_da_placa == true:
		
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

	if Input.is_action_just_pressed("interagir") and perto_do_bau == true and bau_aberto == false:
		$bau_simples/anima_bau.play("bau")
		bau_aberto = true
		
	if Input.is_action_just_released("interagir") and perto_da_chave_bau == true:
		chave_do_bau = true
		$chave_bau.queue_free()

func _on_placa_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_da_placa = true
		$"../Personagem/interacao".play()
		$"../Personagem/interacao".visible = true
		
func _on_placa_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_da_placa = false
		em_dialogo = false
		painel_dialogo.hide()
		label.hide()
		$"../Personagem/interacao".visible = false
		
func _on_porta_casa_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem") and chave_da_casa == true:
		$"../Personagem".position = $"../camada0_chao/local_casa".global_position
		$"../camada0_chao/camera_dentro_casa".make_current()

func _on_porta_saindo_casa_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		$"../Personagem".position = $"../cenario/local_fora_casa".global_position
		$"../Personagem/Camera2D".make_current()

func _on_chave_casa_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		print("pegou a chave amarela")
		chave_da_casa = true
		$chave_casa.queue_free()


func _on_bau_simples_body_entered(body: Node2D) -> void:
	
	if body.is_in_group("personagem") and chave_do_bau == true:
		perto_do_bau = true
		
func _on_bau_simples_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_do_bau = false
		
		if bau_aberto == true:
			$bau_simples/anima_bau.play_backwards("bau")
			bau_aberto = false


func _on_chave_bau_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_da_chave_bau=true

func _on_chave_bau_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_da_chave_bau=false
