extends CharacterBody2D

@onready var input = $InputController
@onready var movement = $Movement
@onready var animated_sprite = $AnimatedSprite2D

func _ready():
	movement.setup(self)
	#On connecte le signal de input vers movement (pour le mouvement physique) et vers Player (pour les anims)
	input.direction_changed.connect(movement._on_direction_changed)
	input.direction_changed.connect(_on_direction_changed)

func _on_direction_changed(direction: Vector2):
	if direction != Vector2.ZERO:
		animated_sprite.play("Walk")
		animated_sprite.flip_h = direction.x > 0
	else:
		animated_sprite.play("Idle")
