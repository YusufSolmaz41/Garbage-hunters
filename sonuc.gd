extends Control

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
	$SkorLabel.text = "Bölümü başarıyla tamamladın!"

func _on_lobi_butonu_pressed() -> void:
	get_tree().change_scene_to_file("res://menu.tscn")
