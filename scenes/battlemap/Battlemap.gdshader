// Godot 4 - Spatial shader: texture albedo + noise-driven vertical vertex displacement

shader_type spatial;

// uniforms
uniform sampler2D albedo_tex : filter_nearest;							// color texture, pixel friendly with nearest filtering
uniform sampler2D noise_tex  : source_color;							// grayscale noise used for displacement

uniform float   max_height        : hint_range(0.0, 100.0) = 0.5;		// max vertical displacement
uniform float   noise_strength    : hint_range(0.0, 200.0)  = 1.0;		// multiplier for displacement
uniform bool    recalc_normal     = true;								// whether to approximate normals from the noise
uniform float   sample_distance   = 0.01;								// Distance to sample neighbors for normal calculation

// varyings (pass data from vertex -> fragment)
varying vec3 world_pos;													// world coordinate for vertex
varying float added_height;												// height calculation at a UV based on noise texture


///////////////////////////////////////////////////////////////////////////////
void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
    
	added_height = texture(noise_tex, UV).r;
    VERTEX.z += min(added_height * noise_strength, max_height);
}


///////////////////////////////////////////////////////////////////////////////
void fragment() {
	//V Base color below V
    float n = normalize(texture(noise_tex, UV).r);
	
	// Get current height
    float current_height = min(texture(noise_tex, UV).r * noise_strength, max_height);
	current_height = current_height / max_height;
	
	// base color from albedo texture
    vec3 base_col = texture(albedo_tex, UV).rgb;
	base_col = mix(vec3(0.9,1.1,0.4) - base_col, vec3(1.2,1.2,1.0) - base_col, current_height);
	
	
    ALBEDO = base_col;
	//ALPHA = 1.0;
	
	//V NORMAL map below V
    // Sample neighboring heights
	float x_plus_height = texture(noise_tex, UV + vec2(sample_distance, 0.0)).r * min(noise_strength, max_height);
    float x_minus_height = texture(noise_tex, UV - vec2(sample_distance, 0.0)).r * min(noise_strength, max_height);
    float y_plus_height = texture(noise_tex, UV + vec2(0.0, sample_distance)).r * min(noise_strength, max_height);
    float y_minus_height = texture(noise_tex, UV - vec2(0.0, sample_distance)).r * min(noise_strength, max_height);

    // Create edge vectors
    vec3 dx = vec3(2.0 * sample_distance, x_plus_height - x_minus_height, 0.0);
    vec3 dy = vec3(0.0, y_plus_height - y_minus_height, 2.0 * sample_distance);

    // Calculate normal using cross product
    vec3 calculated_normal = normalize(cross(dx, dy));

    NORMAL = normalize(mix((calculated_normal * 0.5 + 0.5), base_col, 0.75));
}