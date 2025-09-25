class_name TicksController
extends Node3D

@onready var timer: Timer = $TickTimer
@onready var tick_label:Label = $interface/MarginContainer/VBoxContainer/Panel/HBoxContainer/CurentTick

@export var finish_tick:int = 36

signal new_tick_started(tick:int)
signal game_end()

## Current Tick
var tick:int = 0

func on_tick_changed():
	tick += 1
	tick_label.text = str(tick)
	if tick>finish_tick:
		on_game_end()
		return
	new_tick_started.emit(tick)


func on_game_end():
	timer.paused = true
	game_end.emit()
