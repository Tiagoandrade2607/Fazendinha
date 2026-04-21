extends Node2D

var tomate =preload("res://CENAS/tomate.tscn")
var grid_size:int = 16
var pode_plantar:bool = false

#mudar o que ira plantar
var itens := ["tomate","milho","nada_selecionado"]
var index := 0
var item_atual := ""

func _ready() -> void:
	$Personagem/tomate.visible = false
	$Personagem/milho.visible = false
func _process(delta: float) -> void:
	pass


func _input(event: InputEvent) -> void:
	

	if Input.is_action_just_pressed("ui_accept") and Dados.semente_tomate >=1 and pode_plantar==true and Dados.por_cima_da_planta == false:
		
		Dados.semente_tomate -= 1
		var instance = tomate.instantiate()
		add_child(instance)
		instance.position = $Personagem.position.snapped(Vector2(grid_size, grid_size))
	
	#muda o valor da cena
	if Input.is_action_just_released("mudar_de_item"):
		index = (index + 1) % itens.size()
		item_atual = itens[index]
		print(item_atual)
		if item_atual == "tomate":
			$Personagem/tomate.visible = true
			$Personagem/milho.visible = false
			tomate = preload("res://CENAS/tomate.tscn")
			
		if item_atual == "milho":

			$Personagem/milho.show()
			$Personagem/tomate.hide()

			tomate = preload("res://CENAS/milho.tscn")
		
		if item_atual == "nada_selecionado":
			
			$Personagem/milho.visible = false
			$Personagem/tomate.visible = false 
			
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		pode_plantar = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		pode_plantar = false
