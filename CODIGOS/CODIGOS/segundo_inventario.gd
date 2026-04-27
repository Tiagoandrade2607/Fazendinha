extends CanvasLayer

var itens:= ["","",""]
var qtd:= [0,0,0]
var max_por_slot:int = 5
var icones = {
	"milho":preload("res://IMAGENS/SEMENTES/semente_milho.png"),
	"tomate":preload("res://IMAGENS/SEMENTES/semente_tomate.png")
}
func  _ready() -> void:
	atualizar_ui()
	hide()
	
func _input(event: InputEvent) -> void:
	if Input.is_action_just_released("inventario_2"):
		visible = not$".".visible

func atualizar_ui():
	$Label.text = texto_slot(0)
	$Label2.text = texto_slot(1)
	$Label3.text = texto_slot(2)
	
	atualizar_icone($TextureRect,0)
	atualizar_icone($TextureRect2,1)
	atualizar_icone($TextureRect3,2)

func texto_slot(i:int)->String:
	if itens[i] == "":
		return ""
	return str(qtd[i])

func atualizar_icone(slot:TextureRect,i:int):
	if itens[i] == "":
		slot.texture = null
	else:
		if itens[i] in icones:
			slot.texture = icones[itens[i]]
			
			# --- FORÇANDO O TAMANHO PELO CÓDIGO ---
			# 1. Manda o nó ignorar o tamanho original gigante da imagem
			slot.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			
			# 2. Mantém a proporção e centraliza
			slot.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			
			# 3. Trava o tamanho exato do quadrado (Ajuste o 40, 40 para o tamanho do seu quadradinho)
			slot.custom_minimum_size = Vector2(40, 40)
			slot.size = Vector2(40, 40)
			# ---------------------------------------
			
		else:
			slot.texture = null
			
func coletar_item (nome_item:String):
	for i in range(3):
		
		if itens[i] == nome_item and qtd[i] < max_por_slot:
			qtd [i] +=1
			atualizar_ui()
			return
			
	for i in range(3):
		if itens[i] == "":
			itens[i] = nome_item
			qtd[i] = 1
			atualizar_ui()
			return
	print("inventario cheio")


func _on_semente_body_entered(body: Node2D) -> void:
	coletar_item("tomate")

func _on_semente_milho_body_entered(body: Node2D) -> void:
	coletar_item("milho")
