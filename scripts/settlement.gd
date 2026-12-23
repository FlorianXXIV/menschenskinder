class_name Settlement extends Node

signal report_income(income)

@export var owning_player: Pawn

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if owning_player:
		var mesh: MeshInstance3D = get_node("MeshInstance3D")
		mesh.mesh.surface_get_material(0).albedo_color = owning_player.pawn_color


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func get_income() -> int:
	return 1


func _on_game_turn_ended() -> void:
	report_income.emit(1) # Replace with function body.

func get_conquered(conquerer: Pawn) -> void:
	var old_owner = owning_player
	owning_player = conquerer
	disconnect("report_income", old_owner._on_settlement_report_income)
	connect("report_income", owning_player._on_settlement_report_income)
	var mesh:MeshInstance3D = get_node("MeshInstance3D")
	mesh.mesh.surface_get_material(0).albedo_color = owning_player.pawn_color
