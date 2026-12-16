precision highp float;

varying vec2 v_texcoord;
uniform sampler2D tex;

const float CURVATURE = 0.045;
const float ABERRATION = 0.0008;
const float SCANLINE_PERIOD = 4.0;
const float SCANLINE_DEPTH = 0.14;
const float MASK_DEPTH = 0.10;
const float VIGNETTE = 0.22;
const float GAIN = 1.12;

vec2 curve(vec2 uv) {
    vec2 centered = uv * 2.0 - 1.0;
    centered *= 1.0 + dot(centered, centered) * CURVATURE;
    return centered * 0.5 + 0.5;
}

vec3 sampleAberrated(vec2 uv) {
    vec2 radial = uv - 0.5;
    float r = texture2D(tex, uv + radial * ABERRATION).r;
    float g = texture2D(tex, uv).g;
    float b = texture2D(tex, uv - radial * ABERRATION).b;
    return vec3(r, g, b);
}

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
    vec2 uv = curve(v_texcoord);

    if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) {
        gl_FragColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }

    vec3 color = sampleAberrated(uv);
    color = apertureMask(color);
    color *= scanline();

    vec2 centered = uv * 2.0 - 1.0;
    color *= 1.0 - VIGNETTE * dot(centered, centered) * 0.5;
    color *= GAIN;

    gl_FragColor = vec4(clamp(color, 0.0, 1.0), 1.0);
}
