extends Area2D

var pode_colher:bool=false
var perto_milho:bool=false
#ANIMAÇÃO MILHO
func _ready() -> void:
	$milho.frame = 0
	await  get_tree().create_timer(2.0).timeout
	$milho.frame = 1
	await  get_tree().create_timer(2.0).timeout
	$milho.frame = 2
	await  get_tree().create_timer(2.0).timeout
	$milho.frame = 3
	await  get_tree().create_timer(2.0).timeout
	$milho.frame = 4
	await  get_tree().create_timer(2.0).timeout
	pode_colher = true
	$milho.frame = 5
#INTERAÇÃO PARA COLHER O MILHO
func _input(event: InputEvent) -> void:
	if Input.is_action_just_released("interagir") and pode_colher == true and perto_milho == true:
		Dados.semente_milho += 2
		Dados.milho += 1
		Dados.por_cima_da_planta = false
		queue_free()
#PERTO DO MILHO
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		Dados.por_cima_da_planta = true
		perto_milho = true
#SAINDO DO MILHO
func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		Dados.por_cima_da_planta = false
		perto_milho = false
		
