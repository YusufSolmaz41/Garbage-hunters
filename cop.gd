extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.toplanan_cop += 1
		
		var etiket = get_tree().root.find_child("PuanYazisi", true, false)
		if etiket:
			etiket.text = "Çöp: " + str(body.toplanan_cop) + "/10"
		
		call_deferred("queue_free")
	else:
		print("Oyuncu dışında bir şey değdi: ", body.name)
