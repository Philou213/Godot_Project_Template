shader_type canvas_item;

uniform sampler2D fog_texture; // The fog of war texture
uniform vec2 screen_size; // Size of the screen
uniform float outline_thickness = 2.0; // Thickness of the white outline

void fragment() {
    vec2 uv = SCREEN_UV; // Get the screen coordinates
    vec4 fog_color = texture(fog_texture, uv); // Sample the fog texture
    vec4 base_color = texture(TEXTURE, UV); // Sample the underlying game world

    float visibility = fog_color.r; // Red channel stores visibility (0 = hidden, 1 = visible)

    // Edge Detection: Check surrounding pixels
    float left = texture(fog_texture, uv + vec2(-outline_thickness / screen_size.x, 0)).r;
    float right = texture(fog_texture, uv + vec2(outline_thickness / screen_size.x, 0)).r;
    float up = texture(fog_texture, uv + vec2(0, -outline_thickness / screen_size.y)).r;
    float down = texture(fog_texture, uv + vec2(0, outline_thickness / screen_size.y)).r;

    bool is_edge = (visibility < 0.5) && (left > 0.5 || right > 0.5 || up > 0.5 || down > 0.5);

    vec4 fog_with_outline = mix(vec4(0, 0, 0, 1), vec4(1, 1, 1, 1), float(is_edge)); // White outline
    vec4 final_fog = mix(fog_with_outline, vec4(0, 0, 0, 1), visibility);

    COLOR = mix(final_fog, base_color, visibility);
}
