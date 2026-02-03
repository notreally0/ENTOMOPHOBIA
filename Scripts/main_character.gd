extends CharacterBody2D

@export var speed := 160
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var facing := "Right"
var attacking := false
var has_sword := false
var is_attacking := false

func _ready():
	anim.animation_finished.connect(_on_anim_finished)
	anim.play(facing + " Idle")


func _physics_process(_d):

	var x := Input.get_action_strength("right") - Input.get_action_strength("left")
	var y := Input.get_action_strength("down") - Input.get_action_strength("up")
	var dir := Vector2(x, y)

	# ===== ATTACK =====
	if Input.is_action_just_pressed("attack") and not attacking:
		attacking = true
		velocity = Vector2.ZERO
		anim.play(facing + " Attack")
		anim.frame = 0
		move_and_slide()
		return

	# ===== LOCK DURING ATTACK =====
	if attacking:
		velocity = Vector2.ZERO
		move_and_slide()
		return

	# ===== FACING (ALWAYS UPDATE FIRST) =====
	if dir.x != 0:
		facing = "Right" if dir.x > 0 else "Left"
	elif dir.y != 0:
		facing = "Front" if dir.y > 0 else "Back"

	# ===== MOVE + ANIMATE =====
	if dir.x != 0 or dir.y != 0:
		velocity = dir.normalized() * speed
		play_safe(facing + " Walk")
	else:
		velocity = Vector2.ZERO
		play_safe(facing + " Idle")

	move_and_slide()


func play_safe(name: String):
	if anim.animation != name:
		anim.play(name)
		anim.frame = 0   # IMPORTANT: fixes Right Walk first-use bug


func _on_anim_finished():
	if anim.animation.ends_with("Attack"):
		attacking = false

func get_sword():
	has_sword = true
	print("You have gotten the sword and now you will be able to kill the mobs")
	
func _input(event):
	if event.is_action_pressed("attack"):
		is_attacking = true
	elif event.is_action_released("attack"):
		is_attacking = false
