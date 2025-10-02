extends Button

@onready var free_money:FreeMoney = %interface

func _on_pressed() -> void:
	%DailyBonusBtn.visible = false
	var rng: RandomNumberGenerator = RandomNumberGenerator.new()
	rng.randomize()
	var r: float = rng.randi_range(10000, 60000)
	free_money.cash += r
