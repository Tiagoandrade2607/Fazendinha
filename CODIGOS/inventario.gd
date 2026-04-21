extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$tomate/qtd_tomate.text =str(Dados.tomate)
	$semente_tomate/qtd_semente_tomate.text =str(Dados.semente_tomate)
	if Dados.semente_tomate <= 0:
		$semente_tomate.hide()
	if Dados.semente_tomate >= 1:
		$semente_tomate.show()
	if Dados.tomate <= 0:
		$tomate.hide()
	if Dados.tomate >= 1:
		$tomate.show()
