extends Node2D

func _ready() -> void:
	pass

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
		
	$milho/qtd_milho.text =str(Dados.milho)
	$semente_milho/qtd_semente_milho.text =str(Dados.semente_milho)
	if Dados.semente_milho <= 0:
		$semente_milho.hide()
	if Dados.semente_milho >= 1:
		$semente_milho.show()
	if Dados.milho <= 0:
		$milho.hide()
	if Dados.milho >= 1:
		$milho.show()
