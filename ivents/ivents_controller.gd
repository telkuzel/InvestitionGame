class_name IventController
extends Node

@export var cash:FreeMoney
@export var deposits:Buy_menu
@export var shares:SharesController
@export var tick_controler:TicksController

@export var _ivents_store:Array[Ivent]
@export var text_popup:PopupCustom
@export var cash_popup:PopupCustom

@export var rumors_question: Array[Control]

var _current_ivent:Ivent

var _generated_ivents:Array[Ivent]

func generate_invents():
	_generated_ivents.clear()
	var pool = []
	for i in range(_ivents_store.size()):
		pool.append(i)
	pool.shuffle()
	var s_pool = pool.slice(0, 4)
	if s_pool.size() < 3:
		s_pool = [0,0,0]
	for i in range(3):
		_generated_ivents.append(
				_ivents_store[s_pool[i]])


func on_new_tick_started(tick:int):
	match tick:
		10:
			emit_ivent(_current_ivent)
			_current_ivent = _generated_ivents[1]
		20:
			emit_ivent(_current_ivent)
			_current_ivent = _generated_ivents[2]
		30:
			emit_ivent(_current_ivent)


func _on_company_button_pressed(idx:int):
	if tick_controler._is_playing:
		text_popup.show_popup(_current_ivent.rumors[idx])
		rumors_question[idx].hide()


func _on_game_started():
	generate_invents()
	_current_ivent = _generated_ivents[0]


func emit_ivent(ivent:Ivent):
	set_question_marks()
	match ivent.type:
		Ivent.IventType.K_RATE:
			deposits.key_rate = (ivent as KRateIvent).new_k_rate
			text_popup.show_popup(ivent.ivent_text)
		Ivent.IventType.MARKER:
			var mark_ivent = ivent as MarketIvent
			shares.set_shares_dir(
					mark_ivent.company_idxs, 
					mark_ivent.new_marker_dir)
			text_popup.show_popup(ivent.ivent_text)
		Ivent.IventType.CASH:
			cash_popup.show_popup_ivent(ivent.ivent_text, ivent)


func _on_payed(ivent:CashIvent):
	cash.cash -= ivent.value
	if ivent.share_idx >= 0 and ivent.share_dir == Share.states.UP:
		shares.set_shares_dir([ivent.share_idx], [ivent.share_dir])


func _on_denyed(ivent:CashIvent):
	if ivent.share_idx < 0:
		cash.cash -= cash.cash * ivent.cash_debuf
	elif ivent.share_dir != Share.states.UP:
		shares.set_shares_dir([ivent.share_idx], [ivent.share_dir])


func _on_cash_ivent_popup_choise_made(ivent: CashIvent, choise: bool) -> void:
	if choise:
		_on_payed(ivent)
	else:
		_on_denyed(ivent)


func set_question_marks():
	for mark in rumors_question:
		mark.show()
