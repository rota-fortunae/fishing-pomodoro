extends CharacterBody2D

@export var speed = 1 #this is small cause it gets overwritten

## string. swim, crawl, or stationary
@export var type = "swim" 


var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var sprite = $Sprite2D
var direction = 1
var target = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().root.size_changed.connect(_on_window_resized)

func _on_window_resized():
	if type != "swim":
		position.y = get_window().get_viewport().get_visible_rect().size.y - $CollisionShape2D.shape.size.y/2 - 13

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if type == "crawl":
		velocity.x = direction * speed
		
		move_and_slide()
		
		if is_on_wall():
			direction *= -1
			sprite.flip_h = (direction < 0)
			
	elif type == "swim":
		if target == null:
			
			var max_x = get_viewport_rect().size.x - 5 - $CollisionShape2D.shape.size.x
			var max_y = get_viewport_rect().size.y - 5 - $CollisionShape2D.shape.size.y
			target = Vector2(randi_range($CollisionShape2D.shape.size.x+5, max_x), randi_range($CollisionShape2D.shape.size.y+10, max_y))
			
			#flip fish to right direction
			if self.position.x > target.x:
				$Sprite2D.flip_h = true
			else:
				$Sprite2D.flip_h = false
		
		velocity = self.position.direction_to(target) * speed
		move_and_slide()

		if self.position.distance_squared_to(target) < 30: #reached position
			target = null
		elif is_on_wall() or is_on_floor() or is_on_ceiling(): #chose a coordinate outside the screen
			target = null
		
