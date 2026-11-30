shader_type canvas_item;

void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	float dist = distance(UV, vec2(0.5, 0.5));
	float fade = smoothstep(0.5, 0.4, dist);
	COLOR = tex * COLOR;
	COLOR.a *= fade;
}