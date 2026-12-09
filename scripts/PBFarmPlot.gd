extends Node2D
class_name PBFarmPlot
## Interactive Cozy Crop Plot: Untilled -> Tilled -> Planted -> Watered -> Harvest

signal stage_changed(stage: int)
signal harvested(item_id: String, qty: int)

enum Stage { UNTILLED, TILLED, PLANTED, WATERED, READY }

@export var crop_item_id: String = "wheat_sheaf"
@export var harvest_qty: int = 2
var stage: int = Stage.UNTILLED

func _ready() -> void:
	add_to_group("pb_interactable")
	add_to_group("pb_farm_plots")

func interact(actor: Node) -> String:
	match stage:
		Stage.UNTILLED:
			stage = Stage.TILLED
		Stage.TILLED:
			stage = Stage.PLANTED
		Stage.PLANTED:
			stage = Stage.WATERED
		Stage.WATERED:
			stage = Stage.READY
		Stage.READY:
			stage = Stage.TILLED
			var inv = actor.get_parent().get_node_or_null("Inventory") if actor and actor.get_parent() else null
			if inv and inv.has_method("add_item"):
				inv.add_item(crop_item_id, harvest_qty)
			emit_signal("harvested", crop_item_id, harvest_qty)
			emit_signal("stage_changed", stage)
			return "harvested"
	emit_signal("stage_changed", stage)
	return "advanced"

func to_dict() -> Dictionary:
	return {"name": name, "crop": crop_item_id, "stage": stage}

func from_dict(data: Dictionary) -> void:
	crop_item_id = str(data.get("crop", crop_item_id))
	stage = int(data.get("stage", Stage.UNTILLED))
	emit_signal("stage_changed", stage)
