extends CharacterBody2D

const ARROW_SCENE = preload("res://elements/arrow/arrow.tscn")

const SPEED = 300.0

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		shoot()
		pass
	var direction := Input.get_axis("ui_up", "ui_down")
	if direction:
		velocity.y = direction * SPEED
	else:
		velocity.y = move_toward(velocity.x, 0, SPEED)
	move_and_slide()

func _input(event):
	if event.is_action_pressed("ui_cancel"): # "ui_cancel" is Escape by default
		get_tree().quit()
pass

func shoot():
	var arrow = ARROW_SCENE.instantiate()
	arrow.global_position = global_position + Vector2(20, 0)
	add_child(arrow)
