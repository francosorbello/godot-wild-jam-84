extends Node

func _process(_delta):
	if Input.is_action_just_released("click"):
		show_click()

func show_click():
	var tween = create_tween()
	
	var click_node = $ClickSprite.duplicate() as Sprite2D
	var original_color = click_node.modulate
	click_node.modulate = Color(1,1,1,0)
	click_node.visible = true
	
	var original_scale = click_node.scale
	click_node.scale = Vector2.ZERO

	add_child(click_node)
	click_node.global_position = $MousePosGetter.get_global_mouse_position()

	var destroy_node = func ():
		click_node.queue_free() 

	tween.set_parallel(true)
	
	tween.tween_property(click_node,"modulate",original_color,0.1)
	tween.tween_property(click_node,"scale", original_scale,0.1)

	tween.chain().tween_property(click_node,"modulate",Color(1,1,1,0),0.1)
	tween.chain().tween_property(click_node,"scale",Vector2.ZERO,0.1)

	tween.tween_callback(destroy_node)
