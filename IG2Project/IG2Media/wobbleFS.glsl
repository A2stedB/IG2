#version 330 core

in vec2 vUv0;
uniform sampler2D lava;

out vec4 fFragColor;

void main()
{
    fFragColor = vec4(texture(lava, vUv0).rgb, 1.0);
}
