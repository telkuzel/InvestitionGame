extends Panel

@onready var ticks_controller:TicksController = $"../../../../../../.."
@onready var deposit_storage:Node = $"../ScrollContainer/DepositStorage"
@onready var free_money:FreeMoney = $"../../../../../.."
@onready var cash_slider:Slider = $HBoxContainer/VBoxContainer/DepositCashSlider
@onready var duration_slider:Slider = $HBoxContainer/VBoxContainer/DepositDurationSlider

@export var deposit_scene:PackedScene = preload("res://deposit.tscn")

func set_max_deposit():
	cash_slider.max_value = free_money.cash

func buy_deposit():
	if cash_slider.value == 0:
		return
	free_money.cash -= cash_slider.value
	var deposit:Deposit = deposit_scene.instantiate()
	deposit.ticks_controller = ticks_controller
	deposit.cash_in = cash_slider.value * calculate_deposit_rate()
	deposit.tick_end = (ticks_controller.tick 
			+ duration_slider.value)
	deposit.deposit_end.connect(free_money.add_cash)
	deposit_storage.add_child(deposit)
	cash_slider.value = 0
	duration_slider.value = duration_slider.min_value


func calculate_deposit_rate() -> float:
	return 1.10
