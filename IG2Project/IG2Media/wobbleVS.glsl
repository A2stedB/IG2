#version 330 core

in vec4 vertex;
in vec3 normal;
in vec2 uv0;

uniform mat4 modelViewProjMat;
uniform float time;
uniform float amp;
uniform float freq;

out vec2 vUv0;

void main()
{
    // Desplazamos el vertice a lo largo de su normal
    float offset = amp * sin(freq * time + dot(vertex.xyz, normalize(vec3(2.0, 1.7, 2.3))));
    vec3 pos = vertex.xyz + normalize(normal) * offset;
    vUv0 = uv0;
    gl_Position = modelViewProjMat * vec4(pos, 1.0);
}
