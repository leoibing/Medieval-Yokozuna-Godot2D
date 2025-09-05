extends CanvasLayer

signal start_game

func show_message(text):
	$Message.text = text
	$Message.show()
	$MessageTimer.start()
#	$Player.hide()
#	$Enemy.hide()

func show_game_over():
	show_message("Game Over!")
	yield($MessageTimer, "timeout")
	
	$Message.text = "Medieval\nYokozuna"
	$Message.show()
	yield(get_tree().create_timer(1), "timeout")
	$StartButton.show()
	$Player.hide()
	$Enemy.hide()

func update_score(score):
	$ScoreLabel.text = str(score)

func _on_MessageTimer_timeout():
	$Message.hide()
#	$Player.hide()
#	$Enemy.hide()

func _on_StartButton_pressed():
	$StartButton.hide()
	emit_signal("start_game")

func _on_HUD_start_game():
	$Message.hide()
