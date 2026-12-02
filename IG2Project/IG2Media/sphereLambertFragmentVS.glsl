#version 330 core

in vec4 vertex;
in vec3 normal;
in vec2 uv0;

uniform mat4 modelViewProjMat;
uniform mat3 normalMatrix;

out vec3 vNormal;
out vec2 vUv0;

const float PI = 3.14159265359;

void main()
{
    vNormal = normalize(normalMatrix * normal);

    vUv0 = uv0;

    gl_Position = modelViewProjMat * vertex;
}
