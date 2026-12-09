extends Node
## Pixel Borough Lightweight JSON Save/Load & Zone Spawn Autoload (Godot 4)

const DEFAULT_SAVE_PATH := "user://pb_save.json"
var pending_spawn_tag: String = "default"

func save_state(scene_root: Node, path: String = DEFAULT_SAVE_PATH) -> bool:
	var payload: Dictionary = {"scene": "", "player_pos": [160.0, 90.0], "inventory": "", "farm_plots": []}
	if scene_root and scene_root.scene_file_path != "":
		payload["scene"] = scene_root.scene_file_path
	var player = scene_root.get_node_or_null("Player") if scene_root else null
	if player is Node2D:
		payload["player_pos"] = [player.global_position.x, player.global_position.y]
	var inv = scene_root.get_node_or_null("Inventory") if scene_root else null
	if inv and inv.has_method("to_json"):
		payload["inventory"] = inv.to_json()
	for fp_node in scene_root.get_children() if scene_root else []:
		if fp_node.has_method("to_dict"):
			payload["farm_plots"].append(fp_node.to_dict())
	var f := FileAccess.open(path, FileAccess.WRITE)
	if f == null:
		return false
	f.store_string(JSON.stringify(payload, "  "))
	f.close()
	return true

func load_state(scene_root: Node, path: String = DEFAULT_SAVE_PATH) -> bool:
	if not FileAccess.file_exists(path):
		return false
	var f := FileAccess.open(path, FileAccess.READ)
	if f == null:
		return false
	var parsed = JSON.parse_string(f.get_as_text())
	f.close()
	if typeof(parsed) != TYPE_DICTIONARY:
		return false
	var player = scene_root.get_node_or_null("Player") if scene_root else null
	if player is Node2D and parsed.has("player_pos"):
		var pos: Array = parsed["player_pos"]
		if pos.size() >= 2:
			player.global_position = Vector2(float(pos[0]), float(pos[1]))
	var inv = scene_root.get_node_or_null("Inventory") if scene_root else null
	if inv and inv.has_method("from_json") and parsed.has("inventory"):
		inv.from_json(str(parsed["inventory"]))
	for pd in parsed.get("farm_plots", []):
		var target = scene_root.get_node_or_null(str(pd.get("name", ""))) if scene_root else null
		if target and target.has_method("from_dict"):
			target.from_dict(pd)
	return true
