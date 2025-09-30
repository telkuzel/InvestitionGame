class_name CompayButton
extends Button

@export var company_idx:int

signal company_button_pressed(idx:int)

func _on_button_pressed():
	company_button_pressed.emit(company_idx)
