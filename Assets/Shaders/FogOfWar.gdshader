shader_type canvas_item;

uniform float outline_size : hint_range(0.0, 10.0) = 1.0;
uniform vec4 outline_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);

void fragment() {
    // Sample the current pixel.
    vec4 tex_color = texture(TEXTURE, UV);
    float a = tex_color.a;
    
    // Check a 3x3 grid of neighboring pixels.
    float max_alpha = a;
    for (int i = -1; i <= 1; i++) {
        for (int j = -1; j <= 1; j++) {
            vec2 offset = vec2(float(i), float(j)) * outline_size / vec2(textureSize(TEXTURE, 0));
            max_alpha = max(max_alpha, texture(TEXTURE, UV + offset).a);
        }
    }
    
    // If the pixel is transparent but neighbors are not, use the outline color.
    if (a < 0.1 && max_alpha > 0.1) {
        COLOR = outline_color;
    } else {
        COLOR = tex_color;
    }
}
