
//Thanks Reddit https://www.reddit.com/r/gamemaker/comments/81amsw/draw_a_sprite_in_greyscaleblack_and_white/
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

void main()
{
    vec4 base_col = v_vColour * texture2D(gm_BaseTexture, v_vTexcoord);
    float gray = dot(base_col.rgb, vec3(0.2126, 0.7152, 0.0722));
    gl_FragColor = vec4(vec3(gray), base_col.a);
}