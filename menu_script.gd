extends Control

func _on_start_pressed():
	get_tree().change_scene_to_file("res://oyun_sahnesi.tscn")

func _on_settings_pressed():
	print("Ayarlar açılacak")

func _on_exit_pressed():
	get_tree().quit()
