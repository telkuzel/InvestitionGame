class_name PopupCustom
extends Panel

@export var label:Label
@export var timer:TicksController

func show_popup(text:String):
	label.text = text
	self.show()
	timer.pause_game()

func hide_popup():
	self.hide()
	timer.unpause_game()
