extends Node2D

var ponto_esq = 0
var ponto_dir = 0
var screen_size
signal ponto_esq
signal ponto_dir
export (NodePath) var audio
var jogando = false
var score

func _ready():
	screen_size = get_viewport_rect().size
	jogar()
	audio = get_node(audio)
	$Player.hide()
	$Enemy.hide()
	$Sumo.hide()
	$Sumo2.hide()
#	$PontoEsquerda.margin_left = 400
#	$PontoEsquerda.margin_top = 50
#
#	$PontoDireita.margin_right = screen_size.x - 400
#	$PontoDireita.margin_top = 50
	
	if $Player.position.x < 16:
		emit_signal("ponto_dir")
		ponto_dir += 1
		print("main d0")
#		$PontoDireita.text = str(ponto_dir)
#		get_tree().reload_current_scene()
	if $Enemy.position.x > (screen_size.x -16):
		emit_signal("ponto_esq")
		ponto_esq += 1
		print("main e0")

func jogar():
	$Player.show()
	$Enemy.show()
	$Player.screen_size = get_viewport_rect().size
	$Player.position.x = 206
	$Player.position.y = 240
	$Ready.position = $Player.position
	
	$Enemy.screen_size = get_viewport_rect().size
	$Enemy.position.x = 306
	$Enemy.position.y = 240
	$Ready2.position = $Enemy.position
	$Player.stamina = 5000
	$Enemy.stamina = 5000

func game_start():
	$Player.show()
	$Enemy.show()
	$Player.screen_size = get_viewport_rect().size
	$Player.position.x = 206
	$Player.position.y = 240
	$Ready.position = $Player.position
	
	$Enemy.screen_size = get_viewport_rect().size
	$Enemy.position.x = 306
	$Enemy.position.y = 240
	$Ready2.position = $Enemy.position
	
#	print($Enemy.stamina)
	$Player.stamina = 5000
	$Enemy.stamina = 5000
	$StartTimer.start()
	score = 0
	$Player.start($StartPosition.position)
	$StartTimer.start()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")

func game_over():
	$HUD.show_game_over()
	get_tree().call("Player", "Enemy")

func _process(delta: float) -> void:
#	print("Enemy stamina:         ",$Enemy.stamina)
##	print("Enemy strenght: ",$Enemy.strenght)
#	print("Player stamina: ",$Player.stamina)
#	print("Player strenght: ",$Player.strenght)
		
	if ($Player.stamina > $Enemy.stamina) && $Player.stamina > ($Player.stamina/(100*10)) && Input.is_action_pressed("move_right") && $Player.collision:
		$Player.position.x += ($Player.move_speed * delta) / 2
		$Enemy.position.x += ($Enemy.move_speed * delta) / 2
	if ($Enemy.stamina > $Player.stamina) && $Player.stamina > ($Player.stamina/(100*10)) && Input.is_action_pressed("move_left2") && $Enemy.collision:
		$Player.position.x -= ($Player.move_speed * delta) / 2
		$Enemy.position.x -= ($Enemy.move_speed * delta) / 2
		
	if Input.is_action_just_released("move_down") && $Player.stamina > ($Player.stamina/(100*10)) && Input.is_action_pressed("move_right") && $Player.collision:
		$Player.position.x += ($Player.move_speed * delta) / 2
		$Enemy.position.x += ($Enemy.move_speed * delta) / 2
		$Player.stamina += 100
	if Input.is_action_just_released("move_down2") && $Enemy.stamina > ($Enemy.stamina/(100*10)) && Input.is_action_pressed("move_left2") && $Enemy.collision:
		$Player.position.x -= ($Player.move_speed * delta) / 2
		$Enemy.position.x -= ($Enemy.move_speed * delta) / 2
		$Enemy.stamina += 100
		
	if Input.is_action_just_released("move_up") && $Player.collision:
		$Enemy.position.x += ($Enemy.move_speed * delta) * 4
		$Player.stamina -= 100
	if Input.is_action_just_released("move_up2") && $Enemy.collision:
		$Player.position.x -= ($Player.move_speed * delta) * 4
		$Enemy.stamina -= 100

func _on_fallzone_body_entered(body: Node) -> void :#$fall-zone1 $fall-zone2
#	print(body.name)
#	get_tree().reload_current_scene()
	if $Player.position.x < 16:
		emit_signal("ponto_dir")
		ponto_dir += 1
		print("main d1")
#		$PontoDireita.text = str(ponto_dir)
#		get_tree().reload_current_scene()
	if $Enemy.position.x > (screen_size.x -16):
		emit_signal("ponto_esq")
		ponto_esq += 1
		print("main e1")
#		$PontoEsquerda.text = str(ponto_esq)
#		get_tree().reload_current_scene()
#	 #change_scene("res://")
#	get_tree().reload_current_scene()

func _on_fallzone_ponto_dir():
	if $Player.position.x < 16:
		ponto_dir += 1
		$PontoDireita.text = str(ponto_dir)
		emit_signal("ponto_dir")
		print("main d2")

func _on_fallzone2_ponto_esq():
	if $Enemy.position.x > (screen_size.x -16):
		ponto_esq += 1
		$PontoEsquerda.text = str(ponto_esq)
		emit_signal("ponto_esq")
		print("main e2")


func _on_fallzone_ponto_esq():
	if $Enemy.position.x > (screen_size.x -16):
		ponto_esq += 1
		$PontoEsquerda.text = str(ponto_esq)
		emit_signal("ponto_esq")
		print("main e3")

func _on_fallzone2_ponto_dir():
	if $Player.position.x < 16:
		ponto_dir += 1
		$PontoDireita.text = str(ponto_dir)
		emit_signal("ponto_dir")
		print("main d3")


func _on_Main_ponto_dir():
	if $Player.position.x < 16:
		ponto_dir += 1
		$PontoDireita.text = str(ponto_dir)
#		emit_signal("ponto_dir")
		print("main d4")

func _on_Main_ponto_esq():
	if $Enemy.position.x > (screen_size.x -16):
		ponto_esq += 1
		$PontoEsquerda.text = str(ponto_esq)
#		emit_signal("ponto_esq")
		print("main e4")


func _on_Player_ponto_dir():
	if $Player.position.x < 16:
		ponto_dir += 1
		$PontoDireita.text = str(ponto_dir)
		emit_signal("ponto_dir")
		print("main d5")

func _on_Player_ponto_esq():
	if $Enemy.position.x > (screen_size.x -16):
		ponto_esq += 1
		$PontoEsquerda.text = str(ponto_esq)
		emit_signal("ponto_esq")
		print("main e5")

func _on_Enemy_ponto_dir():
	if $Player.position.x < 16:
		ponto_dir += 1
		$PontoDireita.text = str(ponto_dir)
		emit_signal("ponto_dir")
		print("main d6")

func _on_Enemy_ponto_esq():
	if $Enemy.position.x > (screen_size.x -16):
		ponto_esq += 1
		$PontoEsquerda.text = str(ponto_esq)
		emit_signal("ponto_esq")
		print("main e6")


func _on_StartTimer_timeout():
	$ScoreTimer.start()
#	$Player.velocity.x !=0
#	$Player.collision
#	$Enemy.velocity.x !=0
#	$Enemy.collision
	


func _on_HUD_start_game():
	$StartTimer.start()
	audio.play()
	$Player.show()
	$Enemy.show()
	$Ready.hide()
	$Ready2.hide()
	$Sumo.show()
	$Sumo2.show()
	
	$Player.screen_size = get_viewport_rect().size
	$Player.position.x = 206
	$Player.position.y = 240
	
	$Enemy.screen_size = get_viewport_rect().size
	$Enemy.position.x = 306
	$Enemy.position.y = 240
	
	$Player.stamina = 5000
	$Enemy.stamina = 5000
	
	score = 0
	$StartTimer.start()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")


func _on_ScoreTimer_timeout():
#	score = score + 1
	$HUD.update_score(score)
