extends Node2D
class_name PBInteractableNPC
## Cozy Villager NPC that opens the scene PBDialogueBox when interacted with

@export var speaker_name: String = "Village Baker"
@export var dialogue_lines: Array[String] = [
	"Welcome to Harbor Lane! Try tending the farm plots outside.",
	"Bring me 2 Golden Wheat and I will bake warm sourdough loaves."
]
@export var portrait_texture: Texture2D

func _ready() -> void:
	add_to_group("pb_interactable")

func interact(_actor: Node) -> void:
	var dlg = get_tree().get_first_node_in_group("pb_dialogue_box")
	if dlg and dlg.has_method("open_dialogue"):
		dlg.open_dialogue(speaker_name, dialogue_lines, portrait_texture)
