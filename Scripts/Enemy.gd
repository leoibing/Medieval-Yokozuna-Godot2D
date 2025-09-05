extends KinematicBody2D

var velocity = Vector2.ZERO
var move_speed = 480
var maxStrenght = 300
var strenght = 50
var maxStamina = 6000
var minStamina = 0
var stamina = 5000
#var weight = 100
#var skill = 1
var screen_size
#var xPlayerLose = 200
#var playerMaxRangeX = 1260

var collision = null

var ponto_esq = 0
var ponto_dir = 0
signal ponto_esq
signal ponto_dir

signal stamina
signal Contact #contato com inimigo
signal Victoryblue #condicao de vitoria
signal Victoryred #condicao de vitoria

func _ready():
	screen_size = get_viewport_rect().size
#	position.x = 306
#	position.y = 240 #position.y = screen_size.y -241

func _physics_process(delta: float) -> void:
	
	_get_input()
	
	velocity = move_and_slide(velocity)
	
	_set_animation()
	
	var moveVector = Vector2()
	
	if Input.is_action_pressed("move_right2") && stamina > (stamina/(100*10)):
		position.x += move_speed * delta /2
	if Input.is_action_pressed("move_left2") && stamina > (stamina/(100*10)):
		position.x -= move_speed * delta /2
	if Input.is_action_just_pressed("move_left2") && stamina > (stamina/(100*10)):
		position.x -= 100 * delta
		stamina -= 1
		
#	if(position.x < xPlayerLose):
#		position.x = xPlayerLose
#	if(position.x > playerMaxRangeX):
#		position.x = playerMaxRangeX
	
	collision = move_and_collide(moveVector.normalized() * delta)
	if velocity.x !=0 && collision && (stamina > 0):#empurrar caminhando
		stamina -= 2
	if velocity.x ==0 && collision && (stamina > 0):#caminhando aguentando
		stamina -= 1
	if velocity.x ==0 && !collision:#parado empurrando
		stamina -= 0
	elif (velocity.x !=0 && !collision):#caminhar
		if(stamina < maxStamina):
			stamina += 1
#			stamina = maxStamina
#	else:
#		if(stamina < maxStamina):
#			stamina += 3
#			stamina = maxStamina

func _get_input():
	velocity.x = 0
	var move_direction = int(Input.is_action_pressed("move_right2")) - int(Input.is_action_pressed("move_left2"))
	velocity.x = lerp(velocity.x, move_speed * move_direction, 0.2)

func _set_animation():
	var anim = "collision" #empurrar caminhando
	if (velocity.x ==0) && !collision && !Input.is_action_pressed("move_right") && !Input.is_action_pressed("move_down") && !Input.is_action_pressed("move_up") && !Input.is_action_pressed("move_left") && Timer:
		anim = "ready" #
	if (velocity.x !=0 && !collision):
		anim = "run" #caminhando
	if (velocity.x !=0 && collision) || (velocity.x ==0 && collision):
		anim = "collision" #empurrar caminhando
	elif (velocity.x ==0 && !collision && !$StarTimer) || (Input.is_action_just_released("move_up") && collision):
		anim = "idle" #parado empurrando
	if $anim.assigned_animation != anim:
		$anim.play(anim)

func _on_HUD_start_game():
	pass # Replace with function body.


func _on_StaminaEnemy_hide():
	stamina


func _process(delta):
	if (position.x < 16):
		emit_signal("ponto_dir")
		print("ene d09")

	if (position.x > (screen_size.x -16)):
		emit_signal("ponto_esq")
		print("ene e09")
	
func _on_Player_ponto_dir():
	ponto_dir += 1
	$PontoDireita.text = str(ponto_dir)
	print("ene d10")

func _on_Player_ponto_esq():
	ponto_esq += 1
	$PontoEsquerda.text = str(ponto_esq)
	print("ene e10")
	
export (PackedScene) var Mob #
var score


func game_over():
	$ScoreTimer.stop()
	$MobTimer.stop()
	$HUD.show_game_over()
	get_tree().call_group("mobs", "queue_free")

func game_start():
	score = 0
	$Player.start($StartPosition.position)
	$StartTimer.start()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")

func _on_MobTimer_timeout():
	$MobPath/MobSpawnLocation.offset = randi()
	var mob = Mob.instance()
	add_child(mob)
	var direction = $MobPath/MobSpawnLocation.rotation + (PI / 2)
	mob.position = $MobPath/MobSpawnLocation.position
	direction += rand_range(-PI / 4, PI / 4)
	mob.rotation = direction
	mob.linear_velocity = Vector2(rand_range(mob.min_speed, mob.max_speed), 0)
	mob.linear_velocity = mob.linear_velocity.rotated(direction)

func _on_ScoreTimer_timeout():
	score = score + 1
	$HUD.update_score(score)

func _on_StartTimer_timeout():
	$MobTimer.start()
	$ScoreTimer.start()

