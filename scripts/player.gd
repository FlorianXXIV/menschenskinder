class_name Pawn extends Node

@export var player_name: String
@export var pawn_color: Color

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_turn_ended():
	var settlement = $"../../Settlements/Test_Settlement"
	if settlement.owning_player != self and player_name == "Good Guy":
		settlement.call("get_conquered", self)

func _on_settlement_report_income(income: int) -> void:
	print(player_name, " Income ", income)
