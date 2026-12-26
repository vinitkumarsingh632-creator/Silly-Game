extends Node2D
var moveUp = false
@onready var first = $CanvasLayer/first
@onready var second = $CanvasLayer/second
@onready var third = $CanvasLayer/third
@onready var player = $CanvasLayer/player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CanvasLayer/next.disabled = true
	$CanvasLayer/retry.disabled = true
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !Helper.gameEnded:
		if player.position.x > 940 and player.position.y >380:
			Helper.gameEnded = true
			$CanvasLayer/Label.text = "Congratulations, you won this level"
			$CanvasLayer/Label.visible = true
			$CanvasLayer/next.disabled = false
			$CanvasLayer/next.visible = true
		if player.position.y > 320 or moveUp:
			moveUp = true
			first.position.y = move_toward(first.position.y,-300,10);
			second.position.y = move_toward(second.position.y,-300,10);
			third.position.y = move_toward(third.position.y,-300,10);
		if $CanvasLayer/first/target1.position.x -  player.position.x < 40:
			$CanvasLayer/first/target1.position.x -= 500
		if $CanvasLayer/first/target2.position.x - player.position.x < 40:
			$CanvasLayer/first/spike.visible = true
		if player.position.y > 584:
			Helper.gameEnded = true
			$CanvasLayer/Label.text =  "Oops, you can try again"
			$CanvasLayer/Label.visible = true
			$CanvasLayer/retry.disabled = false
			$CanvasLayer/retry.visible = true
		if player.position.x > 900 and player.position.y > 65:
			$CanvasLayer/second/cutter.move = -10
		
		


func _on_area_2d_area_entered(area: Area2D) -> void:
	
	Helper.gameEnded = true
	$CanvasLayer/player/AnimatedSprite2D.play("die")
	$CanvasLayer/Label.text =  "Oops, you can try again"
	$CanvasLayer/Label.visible = true
	$CanvasLayer/retry.disabled = false
	$CanvasLayer/retry.visible = true

func _on_retry_pressed() -> void:
	
	Helper.gameEnded = false
	get_tree().reload_current_scene()


func _on_cutter_entered(area: Area2D) -> void:
	Helper.gameEnded = true
	$CanvasLayer/player/AnimatedSprite2D.play('die')
	$CanvasLayer/Label.text =  "Oops, you can try again"
	$CanvasLayer/Label.visible = true
	$CanvasLayer/retry.disabled = false
	$CanvasLayer/retry.visible = true
