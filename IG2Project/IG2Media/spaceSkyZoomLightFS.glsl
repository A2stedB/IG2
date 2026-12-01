#version 330 core

in vec2 vUv0;
in vec2 vUvZoom;

uniform sampler2D lightMap;
uniform sampler2D spaceSky;
uniform float luz;

out vec4 fFragColor;

void main()
{
    float factor = 0.75 + 0.25 * luz;
    fFragColor = texture(lightMap, vUv0) * texture(spaceSky, vUvZoom) * factor;
    fFragColor.a = 1.0;
}
