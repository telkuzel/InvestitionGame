class_name FreeMoney
extends Control

@export var start_cash:int = 100000

var cash:int

func _init() -> void:
	cash = start_cash


func add_cash(val:int):
	cash += val
