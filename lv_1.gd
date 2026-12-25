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
		if $CanvasLayer/player.position.x + 50> $CanvasLayer/block8.position.x:
			$CanvasLayer/next.disabled = false
			$"CanvasLayer/next".visible = true
			gameEnded = true
			$CanvasLayer/Label.text = "Congratulations, you won this level"
			$"CanvasLayer/Label".visible = true
		if $CanvasLayer/player.position.y > 500:
			$CanvasLayer/retry.disabled = false
			gameEnded = true
			$CanvasLayer/Label.text = "Oops, you can try again"
			$CanvasLayer/Label.visible = true
			$CanvasLayer/retry.visible = true
		if $CanvasLayer/block8.position.x - $CanvasLayer/player.position.x < 300:
			$"CanvasLayer/cutter".move = 20


func _on_area_2d_area_entered(area: Area2D) -> void:
	if !gameEnded:
		$CanvasLayer/retry.disabled = false
		$CanvasLayer/Label.visible = true
		$CanvasLayer/retry.visible = true
		gameEnded = true
		$CanvasLayer/Label.text = "Oops, you can try again"
	


func _on_button_pressed() -> void:
	get_tree().reload_current_scene()
