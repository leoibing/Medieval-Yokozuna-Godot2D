extends KinematicBody2D

func _physics_process(delta: float) -> void:
	_set_animation()

func _set_animation():
	var anim = "idle"
	if $anim.assigned_animation != anim:
		$anim.play(anim)
