class_name Buy_menu
extends Panel

const TICKS_PER_YEAR: int = 12

@onready var ticks_controller:TicksController = $"../../../../../../../../../.."
@onready var deposit_storage:Node = %DepositStorage
@onready var free_money:FreeMoney = $"../../../../../../../../.."
@onready var cash_slider:Slider = %DepositCashSlider
@onready var duration_slider:Slider = %DepositDurationSlider

@export var year_percent_label: Label
@export var months_label: Label
@export var DurationSliderPercent_lable: Label
@export var SumSliderPercent_lable: Label

@export var key_rate:int = 17
@export var deposit_scene:PackedScene = preload("res://deposit.tscn")
## базовая надбавка (годовых, доли)
@export_range(0.0, 1.0, 0.001) var m0: float = 0.004  
## масштаб бонуса за длительность (годовых) 
@export_range(0.0, 1.0, 0.001) var A: float  = 0.035
## степень роста по длительности   
@export_range(1.0, 3.0, 0.01) var p: float   = 0.9  
## как сильно сумма усиливает бонус   
@export_range(0.0, 2.0, 0.01) var B: float  = 2.2  
## степень влияния суммы   
@export_range(0.1, 3.0, 0.01) var q: float   = 1.5    


func buy_deposit():
	if cash_slider.value == 0:
		return
	var cash_selected:int = (free_money.cash
			* cash_slider.value 
			/ cash_slider.max_value)
	free_money.cash -= cash_selected
	var deposit:Deposit = deposit_scene.instantiate()
	deposit.ticks_controller = ticks_controller
	deposit.cash_in = (cash_selected + cash_selected 
			* calculate_deposit_rate(key_rate, 
					cash_selected, 
					duration_slider.value))
	deposit.tick_end = (ticks_controller.tick 
			+ duration_slider.value)
	
	deposit.cash_on_label = cash_selected
	deposit.ticks_on_label = duration_slider.value
	deposit.percent_on_label = calculate_year_rate(key_rate, 
			cash_selected, 
			duration_slider.value)
	
	deposit.deposit_end.connect(free_money.add_cash)
	deposit_storage.add_child(deposit)
	cash_slider.value = 1
	duration_slider.value = duration_slider.min_value


func calculate_deposit_rate(K_percent: float, P: float, T: int) -> float:
	var K := K_percent / 100.0  
	var I := tier_indicator(P)
	var dur_frac := float(T) / float(TICKS_PER_YEAR)
	var I_pow := pow(I, q) if I > 0.0 else 0.0
	var duration_bonus := A * pow(dur_frac, p)
	var mapped := I_pow / (1.0 + I_pow)
	var amount_bonus := A * B * mapped
	var r_year := K + m0 + duration_bonus + amount_bonus
	var effective := pow(1.0 + r_year, float(T) / float(TICKS_PER_YEAR)) - 1.0
	return effective


func calculate_year_rate(K_percent: float, P: float, T: int) -> float:
	var K := K_percent / 100.0  
	var I := tier_indicator(P)
	var dur_frac := float(T) / float(TICKS_PER_YEAR)
	var I_pow := pow(I, q) if I > 0.0 else 0.0
	var duration_bonus := A * pow(dur_frac, p)
	var mapped := I_pow / (1.0 + I_pow)
	var amount_bonus := A * B * mapped
	var r_year := K + m0 + duration_bonus + amount_bonus
	return r_year


func tier_indicator(P: float) -> float:
	if P >= 1000000:
		return 0.90
	elif P >= 200000:
		return 0.70
	elif P >= 100000:
		return 0.55
	elif P >= 50000:
		return 0.36
	elif P >= 30000:
		return 0.25
	elif P >= 15000:
		return 0.12
	return 0.0


func _on_slider_value_change(val: float):
	var cash_selected:int = (free_money.cash
			* cash_slider.value 
			/ cash_slider.max_value)
	year_percent_label.text = "%0.2f" % (calculate_year_rate(key_rate, 
					cash_selected, 
					duration_slider.value) * 100) + "%"
	months_label.text = "%0.0f" % duration_slider.value
	DurationSliderPercent_lable.text = "%0.0f" % duration_slider.value + " мес."
	SumSliderPercent_lable.text = "%0.0f" % cash_slider.value  + "%"


func _on_new_tick_started(tick: int):
	if (36 - tick) - duration_slider.max_value <= 0:
		duration_slider.max_value = (36 - tick) - 1


func _on_game_started():
	duration_slider.max_value = 12
