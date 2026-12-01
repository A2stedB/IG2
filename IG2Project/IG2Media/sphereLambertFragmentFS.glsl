#version 330 core

in vec3 vNormal;
in vec2 vUv0;

uniform sampler2D lava;
uniform sampler2D blackRock;
uniform float Flipping;
uniform vec3 lightDir;

out vec4 fFragColor;

void main()
{
    vec4 color = texture(lava, vUv0);
    // Quitamos los fragmentos rojos
    if (color.r > 0.85)
        discard;

    vec3 n = normalize(vNormal);
    bool frontFacing = Flipping > 0 ? gl_FrontFacing : !gl_FrontFacing;
    if (!frontFacing)
    {
        color = texture(blackRock, vUv0);
        n = -n;
    }

    float lambert = max(dot(n, normalize(-lightDir)), 0.0);
    fFragColor = vec4(color.rgb * lambert, 1.0);
}
