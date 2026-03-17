class_name Player extends CharacterBody3D

# Components
@onready var input_component: InputComponent = %InputComponent
@onready var movement_component: MovementComponent = %MovementComponent
@onready var health_component: HealthComponent = %HealthComponent


func _ready() -> void:
	# Connects "health_depleted" signal to "_on_died" function
	health_component.health_depleted.connect(_on_died)

func _physics_process(delta: float) -> void:
	# Read controls
	input_component._update()
	
	if input_component.hurt_pressed:
		health_component._take_damage(10.0)
	if input_component.heal_pressed:
		health_component._heal(10.0)
	
	# Reads movement component
	movement_component.direction = input_component.move_dir
	movement_component.wants_jump = input_component.jump_pressed
	movement_component._tick(delta)

func _on_died() -> void:
	print("Player died!")
