extends Node2D

# buttons
@onready var visualButton = $visualModeButton
@onready var audioButton = $audioModeButton
@onready var bothButton = $bothModeButton

func _ready() -> void:
	# enables and disables buttons
	if Global.rhythmMode == "visual":
		visualButton.disabled = true
		audioButton.disabled = false
		bothButton.disabled = false
	elif Global.rhythmMode == "audio":
		audioButton.disabled = true
		visualButton.disabled = false
		bothButton.disabled = false
	elif Global.rhythmMode == "both":
		bothButton.disabled = true
		visualButton.disabled = false
		audioButton.disabled = false

func _on_visual_mode_button_pressed() -> void:
	# disables and enables buttons
	visualButton.disabled = true
	audioButton.disabled = false
	bothButton.disabled = false
	
	# changes the variable that edits the rhythm mode
	Global.rhythmMode = "visual"

func _on_audio_mode_button_pressed() -> void:
	audioButton.disabled = true
	visualButton.disabled = false
	bothButton.disabled = false
	
	Global.rhythmMode = "audio"

func _on_both_mode_button_pressed() -> void:
	bothButton.disabled = true
	visualButton.disabled = false
	audioButton.disabled = false
	
	Global.rhythmMode = "both"
