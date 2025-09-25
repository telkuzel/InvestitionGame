class_name Share
extends Resource

@export var cost:int:
	get: 
		return cost
	set(value):
		cost_changed.emit(value)
		cost = value
## Set minimum increase rate where 1.00 is 100%
@export var min_persent_change:float
## Set maximum increase rate where 1.00 is 100%
@export var max_persent_chage:float

signal cost_changed(cost:int)
