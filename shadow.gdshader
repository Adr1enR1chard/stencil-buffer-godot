shader_type spatial;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	// Called for every pixel the material is visible on.
}

void light() {
	vec3 view_dir = normalize(VIEW);
	vec3 normal = normalize(NORMAL);
	vec3 light_dir = normalize(LIGHT);

	float NdotL = dot(normal, light_dir);
	// Final output
	vec3 light = normalize(LIGHT) * ATTENUATION;
	DIFFUSE_LIGHT = step(0.001, NdotL) * LIGHT_COLOR;
}
