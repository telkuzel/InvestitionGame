# to remove
class_name Rumors
extends Resource

@export var texts:Array[String]
@export var ivent_type:Ivent.IventType = Ivent.IventType.K_RATE
@export var is_k_rate_grow := false
@export var market_dir:Share.states = Share.states.UP
## -1 - all companies
@export var company_idx := -1
