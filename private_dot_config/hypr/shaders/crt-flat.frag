precision highp float;

varying vec2 v_texcoord;
uniform sampler2D tex;

const float SCANLINE_PERIOD = 4.0;
const float SCANLINE_DEPTH = 0.14;
const float MASK_DEPTH = 0.10;
const float VIGNETTE = 0.18;
const float GAIN = 1.12;

vec3 apertureMask(vec3 color) {
    float column = mod(gl_FragCoord.x, 3.0);
    vec3 mask = vec3(
        column < 1.0 ? 1.0 : 1.0 - MASK_DEPTH,
        column >= 1.0 && column < 2.0 ? 1.0 : 1.0 - MASK_DEPTH,
        column >= 2.0 ? 1.0 : 1.0 - MASK_DEPTH
    );
    return color * mask;
}

float scanline() {
    float phase = 6.28318530718 * gl_FragCoord.y / SCANLINE_PERIOD;
    return 1.0 - SCANLINE_DEPTH * (0.5 + 0.5 * cos(phase));
}

void main() {
    vec3 color = texture2D(tex, v_texcoord).rgb;

    color = apertureMask(color);
    color *= scanline();

    vec2 centered = v_texcoord * 2.0 - 1.0;
    color *= 1.0 - VIGNETTE * dot(centered, centered) * 0.5;
    color *= GAIN;

    gl_FragColor = vec4(clamp(color, 0.0, 1.0), 1.0);
}
