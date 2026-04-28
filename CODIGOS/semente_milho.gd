extends Area2D

#TESTE SEMENTE DE MILHO

var perto_do_item :bool = false

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		
		$"../../Personagem/interacao".show()
		$"../../Personagem/interacao".play("interrogacao")
		
		$"../../Personagem/tomate".hide()
		$"../../Personagem/milho".hide()
		
		perto_do_item = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		
		$"../../Personagem/interacao".hide()

		perto_do_item = false

	
func _input(event: InputEvent) -> void:

	if Input.is_action_just_pressed("interagir") and perto_do_item == true:
		
		Dados.semente_milho += 1

		$"../../Personagem/interacao".hide()
		
		queue_free()
