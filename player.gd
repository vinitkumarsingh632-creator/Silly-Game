extends CharacterBody2D
var run = false
func _physics_process(delta: float) -> void:
	if is_on_floor() and !run:
		$AnimatedSprite2D.play("idle")
	if not is_on_floor():
		velocity += get_gravity() * delta * 3.0
	if Input.is_action_pressed("ui_right"):
		$AnimatedSprite2D.play("run")
		run = true
		velocity.x = 200
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = -600
		$AnimatedSprite2D.play("jump")
	move_and_slide()
