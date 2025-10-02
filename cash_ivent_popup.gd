class_name CashPopup
extends PopupCustom

signal choise_made(ivent:CashIvent, choise:bool)

var _ivent:CashIvent

@export var cash: FreeMoney
@export var accept_button: Button

func _on_accept_pressed():
	choise_made.emit(_ivent,true)
	accept_button.show()
	hide_popup()


func _on_deny_pressed():
	choise_made.emit(_ivent, false)
	accept_button.show()
	hide_popup()


func show_popup_ivent(text:String, ivent: CashIvent):
	_ivent = ivent
	if cash.cash < ivent.value:
		show_popup(ivent.no_cash_text)
		accept_button.hide()
	else:
		show_popup(text)
