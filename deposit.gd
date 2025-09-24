class_name Deposit
extends Panel

signal deposit_end(cash:int)

var ticks_controller:TicksController
var cash_in:int
var tick_end:int

func _ready() -> void:
	ticks_controller.new_tick_started.connect(new_tick_started)


func new_tick_started(tick:int):
	if tick == tick_end:
		deposit_end.emit(cash_in)
		ticks_controller.disconnect("new_tick_started", new_tick_started)
		queue_free()
