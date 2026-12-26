extends Node2D
var gameEnded = false
var targetSlide = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CanvasLayer/retry.disabled = true
	$CanvasLayer/next.disabled = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !gameEnded:
		if  $"CanvasLayer/target".position.x - $"CanvasLayer/player".position.x  < 20 and !targetSlide:
			targetSlide = true
			$"CanvasLayer/target".position.x -= 100
		if $CanvasLayer/player.position.x + 50> $CanvasLayer/block8.position.x and $CanvasLayer/player.is_on_floor():
			$CanvasLayer/next.disabled = false
			$"CanvasLayer/next".visible = true
			gameEnded = true
			$CanvasLayer/Label.text = "Congratulations, you won this level"
			$"CanvasLayer/Label".visible = true
			Helper.gameEnded = true 
		if $CanvasLayer/player.position.y > 500:
			$CanvasLayer/retry.disabled = false
			gameEnded = true
			Helper.gameEnded = true
			$CanvasLayer/Label.text = "Oops, you can try again"
			$CanvasLayer/Label.visible = true
			$CanvasLayer/retry.visible = true
		if $CanvasLayer/block8.position.x - $CanvasLayer/player.position.x < 300:
			$"CanvasLayer/cutter".move = 20


func _on_area_2d_area_entered(area: Area2D) -> void:
	if !gameEnded:
		$CanvasLayer/player/AnimatedSprite2D.play("die")
		$CanvasLayer/retry.disabled = false
		Helper.gameEnded = true
		$CanvasLayer/Label.visible = true
		$CanvasLayer/retry.visible = true
		gameEnded = true
		$CanvasLayer/Label.text = "Oops, you can try again"
	


func _on_button_pressed() -> void:
	Helper.gameEnded = false
	get_tree().reload_current_scene()


func _on_next_pressed() -> void:
	pass # Replace with function body.
