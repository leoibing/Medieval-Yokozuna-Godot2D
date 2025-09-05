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

signal Contact #contato com inimigo
signal Victoryblue #condicao de vitoria
signal Victoryred #condicao de vitoria

func _ready():
	screen_size = get_viewport_rect().size
#	position.x = 206
#	position.y = 240 #position.y = screen_size.y -241

func _physics_process(delta: float) -> void:
	
	_get_input()
	
	velocity = move_and_slide(velocity)
	
	_set_animation()
	
	var moveVector = Vector2()
	
	if Input.is_action_pressed("move_right") && stamina > (stamina/(100*10)): #2
		position.x += move_speed * delta /2
	if Input.is_action_pressed("move_left") && stamina > (stamina/(100*10)): #2
		position.x -= move_speed * delta /2
	if Input.is_action_just_pressed("move_right") && stamina > (stamina/(100*10)): #move_left2
		position.x += 100 * delta
		stamina -= 1
#	if Input.is_action_pressed("move_right2") && stamina > (stamina/(100*10)): #2
#		position.x += move_speed * delta /2
#	if Input.is_action_pressed("move_left2") && stamina > (stamina/(100*10)): #2
#		position.x -= move_speed * delta /2
#	if Input.is_action_just_pressed("move_left2") && stamina > (stamina/(100*10)): #move_left2
#		position.x += 100 * delta
#		stamina -= 1
		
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
	elif (velocity.x >=0 && !collision):#caminhar
		if(stamina < maxStamina):
			stamina += 1
#	elif (velocity.x >=0 && !collision):#caminhar #
#		if(stamina < maxStamina):
#			stamina += 1

func start(pos):
	position = pos
	show()
	$Collision.disabled = false

func _get_input():
	velocity.x = 0
	var move_direction = int(Input.is_action_pressed("move_right")) - int(Input.is_action_pressed("move_left"))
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

func _process(delta):
	if (position.x < 16):
		emit_signal("ponto_dir")
		ponto_dir += 1
		print("p d7")

#	if (position.x > (screen_size.x -16)):
#		emit_signal("ponto_esq")
#		print("p e7")
#
func _on_Player_ponto_dir():
	ponto_dir += 1
	$PontoDireita.text = str(ponto_dir)
	print("p d8")

func _on_Player_ponto_esq():
	ponto_esq += 1
	$PontoEsquerda.text = str(ponto_esq)
	print("p e8")
	
func _on_Player_body_entered(body):
	hide()
	emit_signal("hit")
	$CollisionShape2D.set_deferred("disabled", true)

