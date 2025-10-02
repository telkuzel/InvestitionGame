class_name SharesController
extends TabContainer

signal on_tick_changed(tick:int)
signal game_end()

@onready var free_money: FreeMoney = %interface
@onready var stocks_storage:Node = %StocksVBoxContainer
@onready var fonds_storage:Node

## Array of all shares whith init settings
@export var shares:Array[Share]
@export var stock_scene:PackedScene = preload("res://stock_design.tscn")

func _ready() -> void:
	for share in shares:
		share.set_params(Share.states.PLATO)
		var stock:Stock = stock_scene.instantiate()
		stock.share = share
		stock.free_money = free_money
		on_tick_changed.connect(stock.on_tick_changed)
		game_end.connect(stock._on_game_end)
		stocks_storage.add_child(stock)


func _on_game_end():
	for share in shares:
		share.set_params(Share.states.PLATO)
	game_end.emit()


func tick_changed(tick:int):
	for share in shares:
		change_share_cost(share)
	on_tick_changed.emit(tick)


func change_share_cost(share:Share):
	var percent = generate_monthly_change(share.delta, share.change)
	share.cost = share.cost * (1 + percent/100)


func generate_monthly_change(mu: float, sigma: float):
	var rng: RandomNumberGenerator = RandomNumberGenerator.new()
	rng.randomize()
	var r: float = rng.randfn(mu, sigma)
	var change: float = r * 100.0
	return change


func set_shares_dir(idxs:Array[int], dir:Array[Share.states]):
	for idx in range(idxs.size()):
		shares[idxs[idx]].marker = dir[idx]
