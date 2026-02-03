extends StaticBody2D

@export var player = 2
var points = 0

signal scored(points, player)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func hit():
	print("player ", player, " scored")
	points += 1
	scored.emit(points, player)
