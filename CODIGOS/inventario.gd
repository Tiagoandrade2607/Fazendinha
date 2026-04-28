extends Node2D

var item_mouse_em_cima:String = ""
var texto_dos_itens:String = ""

func _process(delta: float) -> void:
	#MOSTRA SE PASSAR O MOUSE EM CIMA A INFORMAÇÃO DO ITEM "NOME DO ITEM"
	$mostra_mouse_em_cima.text=str(texto_dos_itens)
	$mostra_mouse_em_cima.position = get_global_mouse_position() + Vector2(15, -25)
	
	#QUANTIDADE DO ITEM TOMATE
	$tomate/qtd_tomate.text =str(Dados.tomate)
	#QUANTIDADE DO ITEM SEMENTE DE TOMATE
	$semente_tomate/qtd_semente_tomate.text =str(Dados.semente_tomate)
	#MOSTRA A IMAGEM COM AS INFORMAÇÕES
	if Dados.semente_tomate <= 0:
		$mostrar_nome_semente_tomate/CollisionShape2D.call_deferred("set_disabled",true)
		$semente_tomate.hide()
	if Dados.semente_tomate >= 1:
		$mostrar_nome_semente_tomate/CollisionShape2D.call_deferred("set_disabled",false)
		$semente_tomate.show()
	if Dados.tomate <= 0:
		$tomate.hide()
	if Dados.tomate >= 1:
		$tomate.show()
		
	#QUANTIDADE E NOME DO ITEM MILHO
	$milho/qtd_milho.text =str(Dados.milho)
	#QUANTIDADE E NOME DO ITEM SEMENTE DE MILHO
	$semente_milho/qtd_semente_milho.text =str(Dados.semente_milho)
	#MOSTRA A IMAGEM COM AS INFORMAÇÕES
	if Dados.semente_milho <= 0:
		$mostrar_nome_semente_milho/CollisionShape2D.call_deferred("set_disabled",true)
		$semente_milho.hide()
	if Dados.semente_milho >= 1:
		$mostrar_nome_semente_milho/CollisionShape2D.call_deferred("set_disabled",false)
		$semente_milho.show()
	if Dados.milho <= 0:
		$milho.hide()
	if Dados.milho >= 1:
		$milho.show()

#QUANDO PASSA O MOUSE EM CIMA DO ICONE
func _on_mostrar_nome_semente_tomate_mouse_entered() -> void:
	texto_dos_itens="Semente de Tomate"
	
#QUANDO TIRA O MOUSE EM CIMA DO ICONE
func _on_mostrar_nome_semente_tomate_mouse_exited() -> void:
	texto_dos_itens = ""
	
#QUANDO PASSA O MOUSE EM CIMA DO ICONE
func _on_mostrar_nome_semente_milho_mouse_entered() -> void:
	texto_dos_itens="Semente de Milho"
	
#QUANDO TIRA O MOUSE EM CIMA DO ICONE
func _on_mostrar_nome_semente_milho_mouse_exited() -> void:
	texto_dos_itens = ""
