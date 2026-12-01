#version 330 core

in vec4 vertex;
in vec2 uv0;

uniform mat4 modelViewProjMat;
uniform float sintime;

out vec2 vUv0;
out vec2 vUvZoom;

void main()
{
    float zoom = 0.75 + 0.25 * sintime;
    vUv0 = uv0;
    vUvZoom = (uv0 - 0.5) * zoom + 0.5;
    gl_Position = modelViewProjMat * vertex;
}
