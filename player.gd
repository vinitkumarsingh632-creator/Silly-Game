extends CharacterBody2D
var run = false
var flipped = false
func _physics_process(delta: float) -> void:
	if not is_on_floor():
			velocity += get_gravity() * delta * 3.0
	if !Helper.gameEnded:
		
		if is_on_floor() and !run:
				$AnimatedSprite2D.play("idle")
		
		if Input.is_action_pressed("ui_right"):
			$AnimatedSprite2D.play("run")
			run = true
			velocity.x = 400
			if flipped:
				scale.x = -1
				flipped = false
		if Input.is_action_just_pressed("ui_up") and is_on_floor():
			velocity.y = -800
			$AnimatedSprite2D.play("jump")
		if Input.is_action_just_released("ui_right") and run:
			$AnimatedSprite2D.play("idle")
			run = false
			velocity.x = 0
		if Input.is_action_pressed("ui_left") and !run:
			velocity.x  = -400
		
			run = true
		
			if !flipped:
				flipped = true
				scale.x = -1
			$AnimatedSprite2D.play("run")
		if Input.is_action_just_released("ui_left") and run:
			run = false
			$AnimatedSprite2D.play("idle")
			velocity.x = 0
		
	move_and_slide()
