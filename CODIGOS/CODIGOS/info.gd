extends CanvasLayer

var inventario_scene :=preload("res://CENAS/inventario.tscn")
var inventario_instance :Node=null

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass
	
func _input(event: InputEvent) -> void:
	if Input.is_action_just_released("inventario") and inventario_instance == null:
		inventario_instance = inventario_scene.instantiate()
		add_child(inventario_instance)
	elif Input.is_action_just_released("inventario") and inventario_instance != null:
		inventario_instance.queue_free()
		inventario_instance=null
