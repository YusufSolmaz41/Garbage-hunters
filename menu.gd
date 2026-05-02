extends Control


func _on_ayarlar_pressed():
	print("Ayarlar açılacak")
	
func _on_button_pressed():
	get_tree().change_scene_to_file("res://Oyun.tscn")
	
func _on_cikis_pressed() -> void:
	get_tree().quit()

func _on_basla_pressed():
	# Başla'ya basınca direkt oyuna değil, bölüm seçme ekranına gider
	get_tree().change_scene_to_file("res://bolum_secme.tscn")
