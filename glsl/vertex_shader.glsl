#version 300 es
uniform float seconds;
layout(location = 0) in vec4 aPosition;
void main() {
    float id = float(gl_VertexID);
    vec2 jitter = vec2(
        sin(seconds * 4.0 + id * 1.7),
        cos(seconds * 3.1 + id * 2.3)
    ) * 0.04;
    gl_Position = vec4(aPosition.xy + jitter, 0.0, 1.0);
}
