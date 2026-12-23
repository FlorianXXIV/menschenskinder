extends Node3D

signal turn_ended

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("end_turn"):
		turn_ended.emit()
	


func _on_turn_ended() -> void:
	pass # Replace with function body.
