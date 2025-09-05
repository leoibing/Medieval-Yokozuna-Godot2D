extends Area2D

var ponto_esq = 0
var ponto_dir = 0

var screen_size
signal ponto_esq
signal ponto_dir

#func _ready():
#	screen_size = get_viewport_rect().size

func _on_fallzone_body_entered(body: Node) -> void :
#	print(body.name)
	get_tree().reload_current_scene() #change_scene("res://")


func _on_fallzone_ponto_dir():
	if $Player:
		ponto_dir += 1
		$PontoDireita.text = str(ponto_dir)
		emit_signal("ponto_dir")
		print("f d11")

func _on_fallzone2_ponto_esq():
	if $Enemy:
		ponto_esq += 1
		$PontoEsquerda.text = str(ponto_esq)
		emit_signal("ponto_esq")
		print("f e11")


func _on_fallzone_ponto_esq():
	if $Enemy:
		ponto_esq += 1
		$PontoEsquerda.text = str(ponto_esq)
		emit_signal("ponto_esq")
		print("f e12")

func _on_fallzone2_ponto_dir():
	if $Player:
		ponto_dir += 1
		$PontoDireita.text = str(ponto_dir)
		emit_signal("ponto_dir")
		print("f d12")


func _on_Enemy_ponto_esq():
	pass # Replace with function body.
