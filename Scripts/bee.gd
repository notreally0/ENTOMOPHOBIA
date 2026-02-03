extends CharacterBody2D

@export var speed := 110
@onready var player = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
	if player == null:
		return

	var dir = (player.global_position - global_position).normalized()
	velocity = dir * speed
	move_and_slide()
