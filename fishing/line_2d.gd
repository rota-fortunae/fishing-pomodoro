extends Line2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	points = [to_local(Vector2(50, 25)), to_local($"../Bobber".position)]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	points = [to_local(Vector2(50, 25)), to_local($"../Bobber".position)]
