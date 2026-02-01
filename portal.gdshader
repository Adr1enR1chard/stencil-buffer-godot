shader_type spatial;
render_mode unshaded, cull_back, depth_draw_always;

uniform sampler2D portal_texture : source_color;

void fragment()
{
    vec2 uv = SCREEN_UV;

    vec4 col = texture(portal_texture, uv);

    ALBEDO = col.rgb;
}