extends CharacterBody2D

@export var speed = 200
@export var player = 1
var input_dir = 0
var ai = false
var last_ball_y = 1080/2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
func _physics_process(delta):
	var screen_size = get_viewport_rect().size
	if player == 1:
		input_dir = Input.get_axis("w", "s") 
	elif player == 2 and not ai:
		input_dir = Input.get_axis("up", "down")
	else:
		var ball_y = get_parent().get_node("ball").global_position.y
		if ball_y > last_ball_y:
			input_dir = 1
		else:
			input_dir = -1
		last_ball_y = ball_y
	
	velocity = transform.y * input_dir * speed
	position.y = clamp(position.y, 0, screen_size.y-$rectangle.size.y)
	move_and_slide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

		
