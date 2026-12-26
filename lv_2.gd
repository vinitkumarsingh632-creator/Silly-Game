extends Node2D

var move = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CanvasLayer/next.disabled = true
	$CanvasLayer/retry.disabled = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $CanvasLayer/player.position.x < 281 and $CanvasLayer/player.position.y > 260:
		Helper.gameEnded = true
		$CanvasLayer/next.disabled = false
		$CanvasLayer/Label.text =  "Congratulations, you won this level"
		$CanvasLayer/Label.visible = true
		$CanvasLayer/next.visible = true
	if move:
		$CanvasLayer/block6.position.y  = move_toward($CanvasLayer/block6.position.y,440,5)
	if $CanvasLayer/player.position.y > 450:
		Helper.gameEnded = true
		$CanvasLayer/Label.text =  "Oops, you can try again"
		$CanvasLayer/Label.visible = true
		$CanvasLayer/retry.disabled = false
		$CanvasLayer/retry.visible = true
	
	


func _on_area_2d_area_entered(area: Area2D) -> void:
	move = true


func _on_retry_pressed() -> void:
	
	Helper.gameEnded = false
	get_tree().reload_current_scene()


func _on_next_pressed() -> void:
	pass # Replace with function body.
