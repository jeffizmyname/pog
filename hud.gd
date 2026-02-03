extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_score(score, player):
	if player == 1:
		$Points1.text = str(score)
	else:
		$Points2.text = str(score)
		
		

func reset() -> void:
	get_parent().get_node("goal1").points = 0
	get_parent().get_node("goal2").points = 0
	$Points1.text = str(0)
	$Points2.text = str(0)
	get_parent().get_node("ball").position = Vector2(1920/2 - 32, 1080/2 - 32)
