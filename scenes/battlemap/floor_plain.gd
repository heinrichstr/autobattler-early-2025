extends MeshInstance3D

var albedo_tex: Texture2D
var noise_tex: Texture2D

var albedo_img: Image
var noise_img: Image 

var max_height : float

var noise_scale
var noise_strength

func _ready() -> void:
	albedo_tex = self.mesh.material.get_shader_parameter("albedo_tex")
	noise_tex = self.mesh.material.get_shader_parameter("noise_tex")
	
	albedo_img = albedo_tex.get_image()
	noise_img = self.mesh.material.get_shader_parameter("noise_tex").noise.get_seamless_image(512,512)
	noise_scale = self.mesh.material.get_shader_parameter("noise_uv_scale")
	noise_strength = self.mesh.material.get_shader_parameter("noise_strength")
	max_height = self.mesh.material.get_shader_parameter("max_height")


## Get the height of the battlemap at a specific world coordinate (only uses x and z of the position)
## Must be on the battlemap. Breaks if X or Z is off of the battlemap
func get_grid_height_at_world_pos(worldpos: Vector3) -> float:
	var floor_size = $".".mesh.size
	
	var uv_x = wrapf(worldpos.x + floor_size.x / floor_size.x, 0, 1)
	var uv_y = wrapf(worldpos.z + floor_size.y / floor_size.y, 0, 1)
	
	uv_x = (worldpos.x + (floor_size.x / 2)) / floor_size.x
	uv_y = (worldpos.z + (floor_size.y / 2)) / floor_size.y
	
	var pixel_pos = Vector2(uv_x * noise_img.get_width(), uv_y * noise_img.get_height())
	
	var n = noise_img.get_pixelv(pixel_pos).r
	
	var disp = min(n * noise_strength, max_height)
	
	return disp
