extends Area2D

var perto_do_item :bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_do_item = true
	pass

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("personagem"):
		perto_do_item = false
	pass # Replace with function body.

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("interagir") and perto_do_item == true:
		Dados.semente_tomate +=1
		queue_free()
