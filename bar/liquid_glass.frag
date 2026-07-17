#version 310 es
precision highp float;
precision highp sampler2D;

layout(location = 0) in vec2 uv;
layout(location = 0) out vec4 out_color;


layout(std140, binding = 0) uniform myUniformBuffer {
    uniform vec2 u_resolution;
    uniform vec4 u_mouse;

};

layout(binding = 1 ) uniform sampler2D u_texture;

vec3 getTextureColorAt(vec2 coord) {
    return texture(u_texture, coord / u_resolution.xy).rgb;
}

float sdf(vec2 coord, vec2 halfSize, float borderRadius) {
    vec2 d = abs(coord) - halfSize + vec2(borderRadius);
    return min(max(d.x, d.y), 0.0) + length(max(d, 0.0)) - borderRadius;   
}

vec3 getBlurredColor(vec2 coord, float blurRadius) {
    vec3 color = vec3(0.0);
    float totalWeight = 0.0;
    
    for (int x = -2; x <= 2; x++) {
        for (int y = -2; y <= 2; y++) {
            vec2 offset = vec2(float(x), float(y)) * blurRadius;
            float weight = exp(-0.5 * (float(x*x + y*y)) / 2.0);
            
            color += getTextureColorAt(coord + offset) * weight;
            totalWeight += weight;
        }
    }
    
    return color / totalWeight;
}

void main() {
    vec2 fragCoord = uv * u_resolution;
    vec2 glassSize = vec2(120.0, 80.0);
    vec2 glassCenter = u_mouse.xy;
    vec2 glassCoord = fragCoord - glassCenter;
  
    float size = min(glassSize.x, glassSize.y);
    float inversedSDF = -sdf(glassCoord, glassSize * 0.5, 16.0) / size;
  
    if (inversedSDF < 0.0) {
        out_color = vec4(getTextureColorAt(fragCoord), 1.0);
        return;
    }
    
    vec2 normalizedGlassCoord = normalize(glassCoord);
    float distFromCenter = 1.0 - clamp(inversedSDF / 0.3, 0.0, 1.0);
    float distortion = 1.0 - sqrt(1.0 - pow(distFromCenter, 2.0));
    vec2 offset = distortion * normalizedGlassCoord * glassSize * 0.5;
    vec2 glassColorCoord = fragCoord - offset;

    float blurIntensity = 1.2;
    float blurRadius = blurIntensity * (1.0 - distFromCenter * 0.5);
    
    float edge = smoothstep(0.0, 0.02, inversedSDF);
    vec2 shift = normalizedGlassCoord * edge * 3.0;
    vec3 glassColor = vec3(
      getBlurredColor(glassColorCoord - shift, blurRadius).r,
      getBlurredColor(glassColorCoord, blurRadius).g,
      getBlurredColor(glassColorCoord + shift, blurRadius).b
    );

    glassColor *= vec3(0.90);  // Glass tint
    out_color = vec4(glassColor, 1.0);
}