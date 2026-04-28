extends CharacterBody2D

@export var velocidade: int=50
var direcao :int=1

#MOVIMENTAÇÃO PORCA DA GALINHA
func _physics_process(delta: float) -> void:
	velocity.x = direcao*velocidade
	move_and_slide()
	if is_on_wall():
		direcao*=-1
	if direcao == 1:
		$anima_galinha.flip_h = true
		$anima_galinha.play("andando")
	if direcao == -1:
		$anima_galinha.flip_h = false
		$anima_galinha.play("andando")
