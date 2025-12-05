extends Sprite3D

var entity_id:int

var cam

#func set_look(cam_input):
	#cam = cam_input
	#look_at(cam.global_transform.origin, Vector3.UP)
#
#func _process(delta):
	#if cam:
		#set_look(cam)
