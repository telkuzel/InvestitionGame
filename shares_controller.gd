class_name SharesController
extends TabContainer

signal on_tick_changed(tick:int)

@onready var free_money: FreeMoney = $"../../.."
@onready var stocks_storage:Node = $Stocks/ScrollContainer/VBoxContainer
@onready var fonds_storage:Node

## Array of all shares whith init settings
@export var shares:Array[Share]
@export var stock_scene:PackedScene = preload("res://stock.tscn")

var rnd = RandomNumberGenerator.new()

func _ready() -> void:
	for share in shares:
		var stock:Stock = stock_scene.instantiate()
		stock.share = share
		stock.free_money = free_money
		on_tick_changed.connect(stock.on_tick_changed)
		stocks_storage.add_child(stock)


func tick_changed(tick:int):
	for share in shares:
		var temp_cost = (share.cost 
				+ share.cost 
				* rnd.randf_range(share.min_persent_change, 
						share.max_persent_chage))
		if temp_cost > 10:
			share.cost = temp_cost
		else:
			share.cost = 10
	on_tick_changed.emit(tick)
