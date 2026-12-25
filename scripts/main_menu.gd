extends Node2D

# buttons

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/main_game.tscn")

func _on_settings_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/settings.tscn")

func _on_credits_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/credits.tscn")

func _on_collection_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/collection.tscn")
