extends Node

@export var speed := 300.0
var body: CharacterBody2D
var direction := Vector2.ZERO

func setup(character: CharacterBody2D):
	body = character

func _physics_process(_delta):
	body.velocity = direction * speed
	body.move_and_slide()

func _on_direction_changed(new_direction: Vector2):
	direction = new_direction
