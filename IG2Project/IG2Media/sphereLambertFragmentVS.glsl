#version 330 core

in vec4 vertex;
in vec3 normal;

uniform mat4 modelViewProjMat;
uniform mat3 normalMatrix;

out vec3 vNormal;
out vec2 vUv0;

const float PI = 3.14159265359;

void main()
{
    vNormal = normalize(normalMatrix * normal);

    // Generamos coordenadas esfericas a partir de la posicion local.
    vec3 p = normalize(vertex.xyz);
    float u = atan(p.z, p.x) / (2.0 * PI) + 0.5;
    float v = asin(clamp(p.y, -1.0, 1.0)) / PI + 0.5;
    vUv0 = vec2(u, v);

    gl_Position = modelViewProjMat * vertex;
}
