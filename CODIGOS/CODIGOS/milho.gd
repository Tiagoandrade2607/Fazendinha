extends Area2D

var pode_colher:bool=false
var perto_milho:bool=false
# Called when the node enters the scene tree for the first time.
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

func _input(event: InputEvent) -> void:
	if Input.is_action_just_released("interagir") and pode_colher == true and perto_milho == true:
		Dados.semente_milho += 2
		Dados.milho += 1
		Dados.por_cima_da_planta = false # <--- AVISA QUE O CHÃO ESTÁ LIVRE
		queue_free() # DESTRÓI A PLANTA LOGO EM SEGUIDA

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		Dados.por_cima_da_planta = true
		perto_milho = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		Dados.por_cima_da_planta = false
		perto_milho = false
		
