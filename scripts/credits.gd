extends Node2D

func _on_github_button_pressed() -> void:
	OS.shell_open("https://github.com/smallzdev")

func _on_portfolio_button_pressed() -> void:
	OS.shell_open("https://smallz.dev")

func _on_font_button_pressed() -> void:
	OS.shell_open("https://github.com/smallzdev/Squiggle-Script")
