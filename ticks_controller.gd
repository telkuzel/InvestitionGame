class_name TicksController
extends Node3D

@onready var timer: Timer = $TickTimer
@onready var tick_label:Label = %CurentTick

@export var finish_tick:int = 36
@export var tab_container: TabContainer
@export var tick_labes_container: Control

@export var popup: PopupCustom
@export var game_end_title: String
@export var game_end_text: String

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
	%Company1Btn.visible = false
	%Company2Btn.visible = false
	%Company3Btn.visible = false
	%Company4Btn.visible = false
	%Company5Btn.visible = false
	tick_labes_container.hide()
	tab_container.current_tab = 0
	tab_container.tabs_visible = false
	_is_playing = false
	#timer.paused = true
	timer.stop()
	popup.show_popup_with_title(game_end_title, game_end_text)
	
	game_end.emit()


func start_traiding():
	if _is_playing:
		return
	%Company1Btn.visible = true
	%Company2Btn.visible = true
	%Company3Btn.visible = true
	%Company4Btn.visible = true
	%Company5Btn.visible = true
	tick_labes_container.show()
	tick_label.text = "0"
	tab_container.tabs_visible = true
	tick = 0
	timer.start(-1)
	timer.paused = false
	_is_playing = true
	gaem_started.emit()


func pause_game():
	timer.paused = true


func unpause_game():
	timer.paused = false
