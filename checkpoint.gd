extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.dogus_noktasi = global_position 
		print("Yeni dogus noktasi: ", global_position)
