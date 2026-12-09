extends CanvasLayer

var player: CharacterBody2D = null
var current_choices: Array[Dictionary] = []

@onready var card_buttons: Array[Button] = [
	$CenterContainer/MainVBox/CardsHBox/Card1,
	$CenterContainer/MainVBox/CardsHBox/Card2,
	$CenterContainer/MainVBox/CardsHBox/Card3
]
@onready var delay_timer: Timer = $InputDelayTimer

func _ready() -> void:
	visible = false
	player = get_tree().get_first_node_in_group("player")
	if player != null:
		player.leveled_up.connect(open_level_up)
	for i in range(card_buttons.size()):
		card_buttons[i].pressed.connect(_on_card_pressed.bind(i))
	delay_timer.timeout.connect(_on_delay_timer_timeout)
	
func open_level_up() -> void:
	var owned_skills: Dictionary = {}
	if player != null:
		owned_skills = player.owned_skills
	current_choices = SkillData.get_random_skills(3, owned_skills)
	for i in range(card_buttons.size()):
		var button := card_buttons[i]
		if i < current_choices.size():
			var skill := current_choices[i]
			var current_rank: int = owned_skills.get(skill["id"], 0)
			if current_rank == 0:
				button.get_node("VBoxContainer/BranchLabel").text = skill["branch"] + " | Slot " + str(owned_skills.size() + 1) + "/" + str(SkillData.MAX_SKILL_SLOTS)
				button.get_node("VBoxContainer/TitleLabel").text = skill["name"]
			else:
				button.get_node("VBoxContainer/BranchLabel").text = skill["branch"] + " | Lv. " + str(current_rank) + " -> " + str(current_rank + 1)
				button.get_node("VBoxContainer/TitleLabel").text = skill["name"] + " (Lv. " + str(current_rank + 1) + ")"
			button.get_node("VBoxContainer/DescLabel").text = skill["desc"]
			button.visible = true
			button.disabled = true
		else:
			button.visible = false
	visible = true
	get_tree().paused = true
	delay_timer.start()
	
func _on_delay_timer_timeout() -> void:
	for button in card_buttons:
		button.disabled = false
		
func _on_card_pressed(card_index: int) -> void:
	if not visible:
		return
	if player != null:
		player.apply_skill(current_choices[card_index]["id"])
	visible = false
	get_tree().paused = false
	if player != null:
		player.check_pending_level_ups()
