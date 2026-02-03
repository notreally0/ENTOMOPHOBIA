extends CharacterBody2D

func body_entered(body):
	if body.is_in_group("player"):
		get_parent().queue_free()
	print ("hi")


func _on_area_2d_body_entered(body: Node2D) -> void:
	print("TOUCHED BY:", body.name)
	if body.is_in_group("player"):
		get_parent().queue_free()
