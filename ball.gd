extends CharacterBody2D

@export var speed = 3
var bounce_sounds = [
	preload("res://bounce1.wav"),
	preload("res://bounce2.wav"),
	preload("res://bounce3.wav"),
	preload("res://bounce4.wav"),	
]
var score_sound = preload("res://Pickup_Coin.wav")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
func start_game(ai):
	velocity = Vector2(200, 200)
	get_parent().get_node("player2").ai = ai

func _physics_process(delta):
	var collision = move_and_collide(velocity * speed * delta)
	if collision:
		print("boink")	
		velocity = velocity.bounce(collision.get_normal())
		if collision.get_collider().has_method("hit"):
			collision.get_collider().hit()
			position = Vector2(1920/2 - 32, 1080/2 - 32)
			$AudioStreamPlayer2D.stream = score_sound
		else:
			$AudioStreamPlayer2D.stream = bounce_sounds[randi_range(0, 3)]
		$AudioStreamPlayer2D.play()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
