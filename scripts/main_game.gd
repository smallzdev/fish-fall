extends Node2D
# NOTE: TO READER, I COMMENT ABOVE THINGS, NOT BELLOW THEM

# onreadys :0

# fishing pannel
@onready var fishPannel = $fishPannel

# fish caught pannel stuff
@onready var fishCaughtPannel = $fishCaught
@onready var rarityLabel = %rarityLabel
@onready var fishBackground = %fishBackgroundSprite
@onready var fishSprite = %fishSprite

# fish and their rarities
var commonFish = ["Tuna"]
var uncommonFish = ["Goldfish"]
var rareFish = ["Placeholder"]
var legendaryFish = ["Pufferfish"]
var mythicalFish = ["Angelafish"]
var extremeFish = ["Placeholder"]
var uberrareFish = ["HOWX"]
var secretFish = ["BRU I FORGOT"]
var radioactiveFish = ["Radioactive Goldfish"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

	
func fished():
	print("fished")
	fishCaughtPannel.visible = true
	fishPannel.visible = false
	# makes a random number, and then subtracts bonusLuck
	var rng = randi_range(1, 2000) - Global.bonusLuck
	# I have no clue what to name this lol, but its a rarity
	# that decides the fish inside the rarity
	var rngInDaRNG = randi_range(1, 3)
	var rarity = null
	
	if rng < 1:
		rarity = "Secret"
		fishSprite.frame = rngInDaRNG
	elif rng > 1 and rng <= 5:
		rarity = "Uber Rare"
		fishSprite.frame = rngInDaRNG
	elif rng > 5 and rng <= 15:
		rarity = "Extreme"
		fishSprite.frame = rngInDaRNG
	elif rng > 15 and rng <= 50:
		rarity = "Mythical"
		fishSprite.frame = rngInDaRNG
	elif rng > 50 and rng <= 200:
		rarity = "Legendary"
		fishSprite.frame = rngInDaRNG
	elif rng > 200 and rng <= 500:
		rarity = "Rare"
		fishSprite.frame = rngInDaRNG
	elif rng > 500 and rng <= 1000:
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


# happens when the user clicks fish
func _on_fish_button_pressed() -> void:
	# placeholder for now, will get into rhythm stuff later
	fished()

func _on_close_fish_caught_pressed() -> void:
	fishCaughtPannel.visible = false
