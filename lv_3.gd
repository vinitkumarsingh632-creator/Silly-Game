extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CanvasLayer/next.disabled = true
	$CanvasLayer/retry.disabled = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $"CanvasLayer/player".position.x  > 730 and $"CanvasLayer/player".position.y > 300:
		$"CanvasLayer/spike".visible = true
	if $CanvasLayer/player.position.y > 450:
		$CanvasLayer/Label.text =  "Oops, you can try again"
		$CanvasLayer/Label.visible = true
		$CanvasLayer/retry.disabled = false
		Helper.gameEnded = true
		$CanvasLayer/retry.visible = true
	if $CanvasLayer/player.position.x > 1010 and $CanvasLayer/player.position.y > 300 and !Helper.gameEnded:
		$CanvasLayer/Label.text =  "Congratulations, you won this level"
		$CanvasLayer/Label.visible = true
		$CanvasLayer/next.disabled = false
		$CanvasLayer/next.visible = true
		Helper.gameEnded = true



	


func _on_area_2d_area_entered(area: Area2D) -> void:
	Helper.gameEnded = true
	$"CanvasLayer/player/AnimatedSprite2D".play('die')
	$CanvasLayer/Label.text =  "Oops, you can try again"
	$CanvasLayer/Label.visible = true
	$CanvasLayer/retry.disabled = false
	$CanvasLayer/retry.visible = true


func _on_retry_pressed() -> void:
	Helper.gameEnded = false
	get_tree().reload_current_scene()
