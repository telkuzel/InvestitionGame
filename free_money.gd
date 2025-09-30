class_name FreeMoney
extends Control

@onready var cash_label:Label = $MarginContainer/VBoxContainer/Panel/HBoxContainer/Cach

@export var start_cash:int = 100000

var cash:int:
	get():
		return cash
	set(value):
		cash_label.text =str(value)
		cash = value

func _ready() -> void:
	cash = start_cash


func add_cash(val:int):
	cash += val
