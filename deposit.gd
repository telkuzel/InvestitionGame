class_name Deposit
extends Panel

signal deposit_end(cash:int)

@onready var cash_label: Label = %CashInDeposit
@onready var availbel: Label = %Duration

@export var percent_label: Label

var ticks_controller:TicksController
var cash_in:int
var tick_end:int

var cash_on_label: int
var percent_on_label: float
var ticks_on_label: int

func _ready() -> void:
	ticks_controller.new_tick_started.connect(new_tick_started)
	cash_label.text = str(cash_on_label) + "₽" 
	availbel.text = str(ticks_on_label) + " мес."
	percent_label.text = "%0.2f" % (percent_on_label * 100) + "%"


func new_tick_started(tick:int):
	ticks_on_label = tick_end - tick
	availbel.text = str(ticks_on_label)
	if tick == tick_end:
		deposit_end.emit(cash_in)
		ticks_controller.disconnect("new_tick_started", new_tick_started)
		queue_free()
