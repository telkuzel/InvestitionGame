class_name CashPopup
extends PopupCustom

signal choise_made(ivent:CashIvent, choise:bool)

var ivent:CashIvent

func _on_accept_pressed():
	choise_made.emit(ivent,true)
	hide_popup()


func _on_deny_pressed():
	choise_made.emit(ivent, false)
	hide_popup()
