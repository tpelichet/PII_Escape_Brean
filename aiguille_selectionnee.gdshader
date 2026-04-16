shader_type canvas_item;

uniform bool actif = false;
uniform vec4 couleur_selection : source_color = vec4(1.0, 1.0, 1.0, 1.0); // La couleur vers laquelle on pulse
uniform float vitesse : hint_range(0.0, 10.0) = 3.0; // Vitesse du clignotement
uniform float intensite : hint_range(0.0, 5.0) = 1.2; // Puissance de la couleur (saturation)

void fragment() {
	vec4 tex = texture(TEXTURE, UV);

	if (actif && tex.a > 0.0) {
		// sin(TIME) donne une valeur entre -1.0 et 1.0
		// On transforme ça pour avoir une valeur entre 0.0 et 1.0
		float oscillation = (sin(TIME * vitesse) + 1.0) / 2.0;

		// On multiplie la couleur par l'oscillation et l'intensité
		// Cela fera varier la couleur entre le noir (0.0) et ta couleur (1.0 * intensité)
		vec3 couleur_finale = couleur_selection.rgb * oscillation * intensite;

		COLOR = vec4(couleur_finale, tex.a);
	} else {
		COLOR = tex;
	}
}
