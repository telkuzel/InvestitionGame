class_name PopupCustom
extends Panel

@export var label:Label
@export var timer:TicksController

@export var title: Label
@export var standart_title: String = "Новости"

func show_popup(text:String):
	title.text = standart_title
	label.text = text
	self.show()
	timer.pause_game()

func hide_popup():
	self.hide()
	timer.unpause_game()


func show_popup_with_title(title_text: String, text: String):
	title.text = title_text
	label.text = text
	self.show()
	timer.pause_game()
