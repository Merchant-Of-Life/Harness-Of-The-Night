extends CanvasLayer

const MENU_SCENE_PATH := "res://ui/main_menu.tscn"

var main: Node2D = null
var player: CharacterBody2D = null

@onready var skills_header: Label = $CenterContainer/SplitHBox/SkillsColumn/SkillsHeader
@onready var slots_grid: GridContainer = $CenterContainer/SplitHBox/SkillsColumn/SlotsGrid

func _ready() -> void:
	visible = false
	main = get_parent()
	player = get_tree().get_first_node_in_group("player")
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		if (main != null and main.has_survived) or (player != null and player.is_dead):
			return
		if not visible and get_tree().paused:
			return
		toggle_pause()
		
func toggle_pause() -> void:
	var is_paused := not get_tree().paused
	if is_paused:
		update_skill_slots()
	get_tree().paused = is_paused
	visible = is_paused
	
func update_skill_slots() -> void:
	if player == null:
		player = get_tree().get_first_node_in_group("player")
	var owned_skills: Dictionary = {}
	if player != null and "owned_skills" in player:
		owned_skills = player.owned_skills
	var skill_ids: Array = owned_skills.keys()
	skills_header.text = "Bound Skills (" + str(skill_ids.size()) + "/" + str(SkillData.MAX_SKILL_SLOTS) + ")"
	for i in range(slots_grid.get_child_count()):
		var slot_panel := slots_grid.get_child(i) as PanelContainer
		var branch_label := slot_panel.get_node("MarginContainer/VBoxContainer/BranchLabel") as Label
		var name_label := slot_panel.get_node("MarginContainer/VBoxContainer/NameLabel") as Label
		if i < skill_ids.size():
			var skill_id: String = str(skill_ids[i])
			var rank: int = int(owned_skills[skill_id])
			var skill_info: Dictionary = SkillData.get_skill_by_id(skill_id)
			branch_label.text = str(skill_info.get("branch", ""))
			name_label.text = str(skill_info.get("name", skill_id)) + " (Lv. " + str(rank) + ")"
			slot_panel.modulate = Color(1, 1, 1, 1)
		else:
			branch_label.text = "Slot " + str(i + 1)
			name_label.text = "Empty"
			slot_panel.modulate = Color(0.55, 0.55, 0.62, 0.75)
		
func _on_resume_button_pressed() -> void:
	get_tree().paused = false
	visible = false
	
func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
	
func _on_main_menu_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(MENU_SCENE_PATH)
