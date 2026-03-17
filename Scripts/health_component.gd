class_name HealthComponent extends Node

# Signals 
signal health_changed(current: float, max: float)
signal health_depleted

# Variables

@export var max_health : float = 100.0

var current_health : float = max_health

func _ready() -> void:
	_emit()
	
func _take_damage(amount: float) -> void:
	current_health = clamp(current_health - amount , 0.0 , max_health)
	_emit()
	if current_health == 0.0:
		health_depleted.emit()

func _heal(amount: float) -> void:
	current_health = clamp(current_health + amount , 0.0 , max_health)
	_emit()

func _emit():
	health_changed.emit(current_health , max_health)
	print("HP: %d / %d" % [current_health, max_health])
