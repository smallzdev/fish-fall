extends Node2D
# NOTE: TO READER, I COMMENT ABOVE THINGS, NOT BELLOW THEM

# onreadys :0

# fish caught pannel stuff
@onready var rarityLabel = %rarityLabel
@onready var fishBackground = %fishBackgroundSprite
@onready var fishSprite = %fishSprite

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
func fished():
	# makes a random number, and then subtracts bonusLuck
	var rng = randi_range(1, 2000) - Global.bonusLuck
	# I have no clue what to name this lol, but its a rarity
	# that decides the fish inside the rarity
	var rngInDaRNG = randi_range(1, 3)
	var rarity = null
	
	if rng < 1:
		rarity = "Secret"
		fishSprite.frame = rngInDaRNG
	elif rng > 1 and rng < 5:
		rarity = "Uber Rare"
		fishSprite.frame = rngInDaRNG
	elif rng > 5 and rng < 15:
		rarity = "Extreme"
		fishSprite.frame = rngInDaRNG
	elif rng > 15 and rng < 50:
		rarity = "Mythical"
		fishSprite.frame = rngInDaRNG
	elif rng > 50 and rng < 200:
		rarity = "Legendary"
		fishSprite.frame = rngInDaRNG
	elif rng > 200 and rng < 500:
		rarity = "Rare"
		fishSprite.frame = rngInDaRNG
	elif rng > 500 and rng < 1000:
		rarity = "Uncommon"
		fishSprite.frame = rngInDaRNG
	else:
		rarity = "Common"
		fishSprite.frame = rngInDaRNG
	
	# changes the label and the background which changes on
	# rarity
	rarityLabel.text = rarity
	fishBackground.animation = rarity
	
	# randomises it so its new
	# NOTE: Must go at the end of this entire function,
	# otherwise it'll cause many problems
	randomize()


# buttons

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/main_game.tscn")

func _on_settings_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/settings.tscn")

func _on_credits_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/credits.tscn")

func _on_collection_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/collection.tscn")
