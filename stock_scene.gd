class_name Stock
extends Control

#@onready var buy_slider: Slider = $VBoxContainer/HBoxContainer_Buy/HSlider
#@onready var sell_slider: Slider = $VBoxContainer/HBoxContainer_Sell/HSlider2
@onready var count_labe: Label = %CountLabel
@onready var cost_label: Label = %CostLabel

@export var slider: Slider

@export var percent_label: Label

var avg_cost := 0
var stocks_bought_ever := 0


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
	cost_label.text = str(share.cost)


func cost_changed(value):
	cost_label.text = str(share.cost) + "₽"


func buy_stocks():
	var avaible_cash = (free_money.cash 
			* slider.value 
			/ slider.max_value)
	var stocks_buy_count: int = avaible_cash / share.cost
	stoks_bought += stocks_buy_count
	free_money.cash -= stocks_buy_count * share.cost
	#sell_slider.max_value = stoks_bought
	calc_avg(stocks_buy_count)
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
	


func calc_avg(val:int):
	if avg_cost == 0:
		avg_cost = val / share.cost
		return
	avg_cost = stocks_bought_ever / avg_cost + val / share.cost


func _on_game_end():
	sell_all()
	set_slider_zero()


func sell_all():
	free_money.cash = stoks_bought * share.cost
	stoks_bought = 0
	#sell_slider.max_value = stoks_bought


func _on_slider_value_changed(val:float):
	percent_label.text = str(val) + "%"
