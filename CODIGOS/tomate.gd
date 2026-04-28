extends Area2D

var pode_colher:bool=false
var perto_tomate:bool=false
#ANIMAÇÃO TOMATE
func _ready() -> void:
	$tomate.frame = 0
	await  get_tree().create_timer(2.0).timeout
	$tomate.frame = 1
	await  get_tree().create_timer(2.0).timeout
	$tomate.frame = 2
	await  get_tree().create_timer(2.0).timeout
	$tomate.frame = 3
	await  get_tree().create_timer(2.0).timeout
	$tomate.frame = 4
	await  get_tree().create_timer(2.0).timeout
	pode_colher = true
	$tomate.frame = 5
#INTERAÇÃO PARA COLHER O TOMATE
func _input(event: InputEvent) -> void:
	if Input.is_action_just_released("interagir") and pode_colher == true and perto_tomate == true:
		Dados.semente_tomate += 2
		Dados.tomate += 1
		Dados.por_cima_da_planta = false
		queue_free()
#PERTO DO TOMATE
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		Dados.por_cima_da_planta = true
		perto_tomate = true
#SAINDO DO TOMATE
func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		Dados.por_cima_da_planta = false
		perto_tomate = false
		
