extends Area2D

func _ready():
	print("Enemy Area ready")

func body_entered(body):
	print("TOUCHED BY:", body.name)
	if body.is_in_group("player"):
		get_parent().queue_free()
