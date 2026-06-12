extends Node2D

const COLLISION_MASK_CARD = 1

var screenSize
var cardBeingDragged

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screenSize = get_viewport_rect().size # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if cardBeingDragged:
		var mousePos = get_global_mouse_position()
		cardBeingDragged.position = Vector2(clamp(mousePos.x, 0, screenSize.x), clamp(mousePos.y, 0, screenSize.y))

func _input(event: InputEvent):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			var card = raycast_check_for_card()
			if card:
				cardBeingDragged = card
		# Raycasr check for card
		else:
			cardBeingDragged = null
			
func raycast_check_for_card():
	var spaceState = get_world_2d().direct_space_state
	var parameters = PhysicsPointQueryParameters2D.new()
	parameters.position = get_global_mouse_position()
	parameters.collide_with_areas = true
	parameters.collision_mask = COLLISION_MASK_CARD
	var result = spaceState.intersect_point(parameters)
	if result.size() > 0:
		return result[0].collider.get_parent()
	return null
