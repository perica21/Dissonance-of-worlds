extends Area2D

@export_file("*.tscn") var target_scene_path: String 
@export var destination_door_name: String # Ovde u Inspectoru upiši ime VRATA u drugoj sceni

func _on_body_entered(body):
	if body.is_in_group("player") and target_scene_path != "":
		# Zapamti na koja VRATA idemo
		Pos.next_spawn_tag = destination_door_name
		get_tree().call_deferred("change_scene_to_file", target_scene_path)
