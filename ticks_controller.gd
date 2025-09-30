class_name TicksController
extends Node3D

@onready var timer: Timer = $TickTimer
@onready var tick_label:Label = $interface/MarginContainer/VBoxContainer/Panel/HBoxContainer/CurentTick

@export var finish_tick:int = 36

signal new_tick_started(tick:int)
signal game_end()
signal gaem_started()

## Current Tick
var tick:int = 0
var _is_playing := false

func on_tick_changed():
	tick += 1
	tick_label.text = str(tick)
	if tick>finish_tick:
		on_game_end()
		return
	new_tick_started.emit(tick)


func on_game_end():
	_is_playing = false
	timer.paused = true
	game_end.emit()


func start_traiding():
	if _is_playing:
		return
	tick = 0
	timer.start(-1)
	timer.paused = false
	_is_playing = true
	gaem_started.emit()


func pause_game():
	timer.paused = true


func unpause_game():
	timer.paused = false
