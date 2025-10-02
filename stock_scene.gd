class_name Stock
extends Control

#@onready var buy_slider: Slider = $VBoxContainer/HBoxContainer_Buy/HSlider
#@onready var sell_slider: Slider = $VBoxContainer/HBoxContainer_Sell/HSlider2
@onready var count_labe: Label = %CountLabel
@onready var cost_label: Label = %CostLabel

@export var slider: Slider

@export var percent_label: Label
@export var BracketLable: Label
@export var BracketLable1: Label

@export var cost_change_label: Label
@export var avg_cost_change_label: Label

@export var name_label: Label

@export var arrow_up: Texture2D
@export var arrow_down: Texture2D

@export var green_theme: Theme
@export var red_theme: Theme

@export var avg_br: Label
@export var cost_br: Label

@export var avg_arrow: TextureRect
@export var cost_arrow: TextureRect

@export var avg_cost_sum_label: Label
@export var logo: TextureRect

var avg_cost := 0:
	get():
		return avg_cost
	set(value):
		_old_avg_cost = avg_cost
		change_diff()
		avg_cost = value
var stocks_bought_ever := 0

var _old_cost: int = 0
var _old_avg_cost: int = 0

var free_money: FreeMoney
var stoks_bought: int = 0:
	get():
		return stoks_bought
	set(value):
		on_stocks_bought_changed(value)
		stoks_bought = value
var share: Share

func _ready() -> void:
	share.cost_changed.connect(cost_changed)
	cost_label.text = str(share.cost) + "₽ "
	name_label.text = share.name
	if share.logo != null:
		logo.texture = share.logo


func cost_changed(value):
	cost_label.text = str(share.cost) + "₽ "
	change_diff()


func change_diff():
	if _old_avg_cost == 0 :
		_old_avg_cost = avg_cost
	else:
		var avg_change: float = ((share.cost - avg_cost) 
				/ (avg_cost as float) * 100)
		avg_cost_change_label.text = " " + "%0.2f" % avg_change + "% )"
		avg_arrow.visible = true
		BracketLable.text = " ("
		if avg_change >= 0:
			avg_cost_change_label.theme = green_theme
			BracketLable.theme = green_theme
			avg_br.theme = green_theme
			avg_arrow.texture = arrow_up
		else:
			avg_cost_change_label.theme = red_theme
			BracketLable.theme = red_theme
			avg_br.theme = red_theme
			avg_arrow.texture = arrow_down
	if _old_cost == 0:
		_old_cost = share.cost
	else:
		var cost_change: float = (share.cost - _old_cost) / (_old_cost as float) * 100
		cost_change_label.text = " " + "%0.2f" % cost_change + "% )"
		BracketLable1.text = "( "
		cost_arrow.visible = true
		if cost_change >= 0:
			BracketLable1.theme = green_theme
			cost_change_label.theme = green_theme
			cost_br.theme = green_theme
			cost_arrow.texture = arrow_up
			cost_label.theme = green_theme
		else:
			BracketLable1.theme = red_theme
			cost_change_label.theme = red_theme
			cost_br.theme = red_theme
			cost_arrow.texture = arrow_down
			cost_label.theme = red_theme
	_old_cost = share.cost
	_old_avg_cost = avg_cost

func buy_stocks():
	var avaible_cash = (free_money.cash 
			* slider.value 
			/ slider.max_value)
	var stocks_buy_count: int = avaible_cash / share.cost
	calc_avg(stocks_buy_count, stoks_bought)
	stoks_bought += stocks_buy_count
	free_money.cash -= stocks_buy_count * share.cost
	#sell_slider.max_value = stoks_bought
	set_slider_zero()


func sell_stock():
	free_money.cash += slider.value * stoks_bought / slider.max_value * share.cost
	stoks_bought -= slider.value * stoks_bought / slider.max_value
	#sell_slider.max_value = stoks_bought
	set_slider_zero()


func set_slider_zero():
	#buy_slider.value = 0
	#sell_slider.value = 0
	slider.value = slider.min_value


func on_tick_changed(tick: int):
	pass


func on_stocks_bought_changed(value:int):
	count_labe.text = str(value) + " шт.  ·"
	avg_cost_sum_label.text = "%0.0f" % (value * avg_cost) + "₽"


func calc_avg(val:int, stocks_count: int):
	if avg_cost == 0 or stocks_count == 0:
		avg_cost = share.cost
		return
	avg_cost = ((stocks_count * avg_cost + val * share.cost) 
			/ (stocks_count + val))


func _on_game_end():
	avg_cost = 0
	_old_avg_cost = 0
	_old_cost = 0
	sell_all()
	set_slider_zero()
	avg_cost_change_label.text = " "
	BracketLable.text = " "
	BracketLable1.text = " "
	cost_change_label.text = " "
	avg_cost_sum_label.text = " "
	count_labe.text = " "
	
	cost_arrow.visible = false
	avg_arrow.visible = false
	


func sell_all():
	free_money.cash += stoks_bought * share.cost
	stoks_bought = 0
	#sell_slider.max_value = stoks_bought


func _on_slider_value_changed(val:float):
	percent_label.text = str(val) + "%"
