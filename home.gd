extends Node2D
 
var fade = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$player.position = Vector2(176.0,311.9421)
	if Helper.popup:
		Helper.gameEnded = true
		
	if Helper.startup:
		$desc.text = "Dodge the danger. Reach PLAY"
		$desc.visible = true
		$Button.visible = true
		Helper.startup = false
		


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	



func _on_button_pressed() -> void:
	Helper.gameEnded = false
	get_tree().reload_current_scene()
	$Button.disabled = true
	Helper.popup = false


func _on_area_2d_area_entered(area: Area2D) -> void:
	$desc.text = "Stay Away From Spikes"
	Helper.gameEnded = true
	$player/AnimatedSprite2D.play("die")
	$desc.visible = true
	$Button.disabled = false
	$Button.visible = true


func _on_play(area: Area2D) -> void:
	get_tree().change_scene_to_file("res://lv_1.tscn")
