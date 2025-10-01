class_name Share
extends Resource

signal cost_changed(cost:int)

enum states {UP, PLATO, DOWN}

@export var name: String
@export var logo: Texture2D

@export var cost:int:
	get: 
		return cost
	set(value):
		cost_changed.emit(value)
		cost = value

@export var _up_change:float
@export var _up_delta:float

@export var _plato_change:float
@export var _plato_delta:float

@export var _down_change:float
@export var _down_delta:float

var marker:states = states.UP:
	get:
		return marker
	set(value):
		set_params(value)
		marker = value
var change:float
var delta:float

func set_params(state:states):
	match state:
		states.UP:
			change = _up_change
			delta = _up_delta
		states.PLATO:
			change = _plato_change
			delta = _plato_change
		states.DOWN:
			change = _down_change
			delta = _down_change
