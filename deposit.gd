class_name Deposit
extends Panel

signal deposit_end(cash:int)

@onready var cash_label: Label = $HBoxContainer/CashInDeposit
@onready var availbel: Label = $HBoxContainer/AvailableThrough

var ticks_controller:TicksController
var cash_in:int
var tick_end:int

func _ready() -> void:
	ticks_controller.new_tick_started.connect(new_tick_started)
	cash_label.text = str(cash_in)
	availbel.text = str(tick_end)


func new_tick_started(tick:int):
	if tick == tick_end:
		deposit_end.emit(cash_in)
		ticks_controller.disconnect("new_tick_started", new_tick_started)
		queue_free()
