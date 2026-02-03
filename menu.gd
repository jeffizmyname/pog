extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func exit_game(): get_tree().quit()

func play_single(): 
	self.visible = false
	get_parent().get_node("ball").start_game(true)

func play_multi(): 
	self.visible = false
	get_parent().get_node("ball").start_game(false)
