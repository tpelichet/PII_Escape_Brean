extends Node2D

# VARIABLES RENITIALISEES ET ACCESSIBLE : 
var dialogue_actif = false 
var mon_tween : Tween 
var choix = false
# Gestion des partitions :
var partition = []
var etape_actuelle = 0
var nom_du_choix = "" 

# SCENARIO/DIALOGUES DE LA SCENE :
var scenarios = {
	"discuter_receptionniste": [
		{"type": "message", "quoi": "Receptionniste : Coucou Ben ! Comment puis-je t'aider ? (S)"},
		{"type": "choix_triple", "nom":"choix_discussion_receptionniste", "quoi": "Est-ce que je peux avoir un bonbon ? (A) --- Est-ce que vous pensez que ma soeur va survivre ? (Z) --- Vous travaillez jusqu'a quelle heure ? (E)"}
	],
	"choix_bonbon": [
		{"type": "message", "quoi": "Receptionniste : Tu es deja venu m'en demander un il y a 5 min ! (S)"},
		{"type": "message", "quoi": "Receptionniste : Qu'est-ce que je vais dire a Presto, Quotidien et Max si tu finis le pot ? (S)"},
		{"type": "message", "quoi": "Receptionniste : Tes parents devraient bientot sortir du bureau de M. Dubois. (S)"}
	],
	"choix_Lisa": [
		{"type": "message", "quoi": "Receptionniste : C'est une question complique Ben. (S)"},
		{"type": "message", "quoi": "Receptionniste : Lisa se bat contre la maladie avec beaucoup de courage. Mais malheureusement cela ne suffit pas toujours .. (S)"},
		{"type": "message", "quoi": "Receptionniste : Mais tu sais, ta soeur est impressionante ! Une creativite hors du commun ! (S)"},
		{"type": "message", "quoi": "Receptionniste : Il parait qu'elle tient un journal intime et que les secrets qu'il renferme sont si grand qu'elle l'a scelle d'un code. (S)"},
		{"type": "message", "quoi": "Receptionniste : Les jeunes de nos jours sont vraiment surprenant ! (S)"},
		{"type": "message", "quoi": "Receptionniste : D'ailleur, depuis qu'ils ont decouvert cette peinture qui brille dans le noir, ils en mettent partout ! Une véritable galere pour l'equipe des nettoyeurs .. (S)"},
		{"type": "message", "quoi": "Receptionniste : Tu as vu l'horloge dans la salle d'attente ? (S)"},
		{"type": "choix_double", "nom":"choix_discussion_horloge", "quoi": "L'horloge avec juste 2 aiguilles ? (A) --- J'aimerais bien mais je suis bien trop petit pour l'atteindre. (Z)"}
	],
	"choix_heure": [
		{"type": "message", "quoi": "Receptionniste : Tu es bien curieux ! (S)"},
		{"type": "message", "quoi": "Receptionniste : Je t'avoue que j'attend la pause avec impatience. (S)"},
		{"type": "message", "quoi": "Receptionniste : L'endroit secret commence a se faire desirer .. (S)"},
		{"type": "message", "quoi": "Receptionniste : Si seulement je pouvais faire avancer le temps ! (S)"}
	],
	"choix_sans_aiguille": [
		{"type": "message", "quoi": "Receptionniste : Exactement ! Encore un coup des gosses ! (S)"},
		{"type": "message", "quoi": "Receptionniste : De base, l'horloge a ete creee avec 4 aiguilles ! Une pour les secondes, une pour les minutes, une pour les heures, .. (S)"},
		{"type": "message", "quoi": "Receptionniste : .. et une pour les jours ! (S)"},
		{"type": "message", "quoi": "Receptionniste : Bon, cette dernière fonctionne bizarrement. Apres le 12eme jour du mois, elle reste bloquee jusqu'au mois suivant. (S)"},
		{"type": "message", "quoi": "Receptionniste : Je ne sais pas si tu as fait attention, mais ces aiguilles ont justement quelque chose de special. (S)"},
		{"type": "message", "quoi": "Receptionniste : Leur design n'a pas ete fait au hasard, comme si elles incarnaient .. (S)"},
		{"type": "message", "quoi": "Receptionniste : .. des animaux. (S)"},
		{"type": "message", "quoi": "Receptionniste : En tout cas, tu peux etre fier de Lisa. (S)"},
		{"type": "message", "quoi": "Receptionniste : C'est elle qui a creee cette merveille ! Un veritable bijou mecanique ! (S)"},
		{"type": "message", "quoi": "Receptionniste : Enfin, si tu enleves les aiguilles et l'accelerateur, ca devient .. (S)"},
		{"type": "message", "quoi": "Receptionniste : .. une simple boite a musique ! (S)"},
		{"type": "message", "quoi": "Receptionniste : Si j'attrappe ces petits chenapans .. (S)"}
	],
	"choix_trop_petit": [
		{"type": "message", "quoi": "Receptionniste : Ah ah ah ! Pas a moi Ben ! (S)"},
		{"type": "message", "quoi": "Receptionniste : Je sais tres bien que vous montez tous sur cette foutue chaise pour jouer avec les aiguilles ! (S) "}
	],
	"discuter_receptionniste_nuit": [
		{"type": "message", "quoi": "Receptionniste : Qui a encore eteind la lumiere ? (S)"},
		{"type": "message", "quoi": "Receptionniste : Les salles gosses ! (S)"},
		{"type": "message", "quoi": "Receptionniste : La semaine derniere, on a encore du sortir trois cadavres d'octogenaires ! Crise cardiaque suite aux multiples flashs lumineux .. (S)"},
		{"type": "message", "quoi": "Receptionniste : Si j'en vois un jouer avec la lumiere, ca va saigner ! (S)"},
		{"type": "message", "quoi": "Receptionniste : Aussi, quelle idee de mettre seulement deux interrupteurs pour l'ensemble de l'hopital ? (S)"},
		{"type": "message", "quoi": "Receptionniste : Sans parler des circuits electriques ! Cette petite fontaine disfonctionne completement ces derniers temps. Un petit coup de chaud ne lui ferait pas de mal. (S)"}
	],
	"discuter_receptionniste_bis": [
		{"type": "message", "quoi": "Receptionniste : Encore envi de papoter ? (S)"},
		{"type": "choix_triple", "nom":"choix_discussion_receptionniste", "quoi": "Est-ce que je peux avoir un bonbon ? (A) --- Est-ce que vous pensez que ma soeur va survivre ? (Z) --- Vous travaillez jusqu'a quelle heure ? (E)"}
	],
	"bonbon_avec_receptionniste": [
		{"type": "message", "quoi": "Receptionniste : Pas touche la mouche ! (S)"}
	],
	"direction_exterieur": [
		{"type": "action", "nom": "ouvrir_porte"}
	]
}

@onready var label_dialogue = $CanvasLayer/PanelContainer/MarginContainer/Ligne/Discussion
@onready var boite_dialogue = $CanvasLayer

func _ready():
	boite_dialogue.visible = false
	$porte_exterieur_ouverte.visible = false
	
	if Data.lumiere == false:
		$ombre.visible = true
		$indice_Dora.visible = true
	else:
		$ombre.visible = false
		$indice_Dora.visible = false
		
	if (0.7*PI/6 < Data.angle_lesard) and (Data.angle_lesard < 1.3*PI/6) :
		$glace.visible = false
		Data.bloc_de_glace = false
	else:
		$glace.visible = true
		Data.bloc_de_glace = true
	
	if Data.sac_hippopotame == true or Data.aiguille_hippopotame == true:
		$aiguille_hippopotame.visible = false

# FONCTIONS DE GESTION DES MESSAGES :
func afficher_message(le_texte: String):
	dialogue_actif = true
	boite_dialogue.visible = true
	var texte_style = le_texte
	var vert_fonce = "[color=61d900]"
	var jaune = "[color=ffe600]"
	var fin_couleur = "[/color]"

	texte_style = texte_style.replace("Receptionniste :", vert_fonce + "Receptionniste :" + fin_couleur)
	texte_style = texte_style.replace("(S)", jaune  + "(S)" + fin_couleur)
	texte_style = texte_style.replace("(A)", jaune  + "(A)" + fin_couleur)
	texte_style = texte_style.replace("(Z)", jaune + "(Z)" + fin_couleur)
	texte_style = texte_style.replace("(E)", jaune  + "(E)" + fin_couleur)
	
	label_dialogue.text = texte_style
	label_dialogue.visible_characters = 0
	
	if mon_tween:
		mon_tween.kill()
	
	mon_tween = create_tween()
	var duree = le_texte.length() * 0.02
	var total = label_dialogue.get_total_character_count()
	mon_tween.tween_property(label_dialogue, "visible_characters", total, duree)

func fermer_tout_dialogue():
	dialogue_actif = false
	choix = false
	boite_dialogue.visible = false 
	partition = []
	etape_actuelle = 0
	nom_du_choix = ""

# FONCTION DE GESTION DES PARTITIONS :
func charger_partition(nom: String):
	partition = scenarios[nom]
	etape_actuelle = 0
	choix = false
	lire_etape()
	
func lire_etape():
	if etape_actuelle >= partition.size():
		fermer_tout_dialogue()
		return

	var etape = partition[etape_actuelle]
	
	match etape["type"]:
		
		"message":
			choix = false 
			afficher_message(etape["quoi"])
			
		"action":
			match etape["nom"]:
				"ouvrir_porte":
					$porte_exterieur_fermee.visible = false
					$porte_exterieur_ouverte.visible = true
					await get_tree().create_timer(0.8).timeout
					create_tween().tween_property($ecran_noir, "modulate:a", 1.0, 2.0)
					await get_tree().create_timer(2.0).timeout
					get_tree().change_scene_to_file("res://Exterieur.tscn")
			etape_actuelle += 1
			lire_etape()

		"choix_double", "choix_triple":
			choix = true
			nom_du_choix = etape["nom"]
			afficher_message(etape["quoi"])

# FONCTION DE GESTION DES EVENTS :
func _input(event):
	if not dialogue_actif: return
	
	# Gestion de S (Défilement ou Suivant) :
	if event is InputEventKey and event.keycode == KEY_S and event.pressed :
		
		# Défilement :
		if label_dialogue.visible_ratio < 1.0:
			if mon_tween:
				mon_tween.kill() 
			label_dialogue.visible_ratio = 1.0 

		# Suivant :
		elif not choix and label_dialogue.visible_ratio == 1.0:
			etape_actuelle += 1
			lire_etape()
			
	# 2. Gestion des choix (A, Z, E) :
	if choix:
		var partition_nommee = ""
		
		if event is InputEventKey and event.keycode == KEY_A:
			match nom_du_choix:
				"choix_discussion_receptionniste": partition_nommee = "choix_bonbon"
				"choix_discussion_horloge": partition_nommee = "choix_sans_aiguille"
		
		elif event is InputEventKey and event.keycode == KEY_Z:
			match nom_du_choix:
				"choix_discussion_receptionniste": partition_nommee = "choix_Lisa"
				"choix_discussion_horloge": partition_nommee = "choix_trop_petit"
		
		elif event is InputEventKey and event.keycode == KEY_E:
			match nom_du_choix:
				"choix_discussion_receptionniste": partition_nommee = "choix_heure"

		if partition_nommee != "":
			charger_partition(partition_nommee)
			
# GESTION DES SCENES : 
func _on_receptionniste_pressed() -> void:
	if not dialogue_actif:
		if Data.lumiere :
			if not Data.dialogue_recep_jour:
				charger_partition("discuter_receptionniste")
				Data.dialogue_recep_jour = true
			else:
				charger_partition("discuter_receptionniste_bis")
		else:
			charger_partition("discuter_receptionniste_nuit")

func _on_tel_pressed() -> void:
	if not dialogue_actif:
		$sonnerie.play()

func _on_pot_vide_pressed() -> void:
	pass 

func _on_pot_bonbon_pressed() -> void:
	if not dialogue_actif:
		charger_partition("bonbon_avec_receptionniste")

func _on_porte_exterieur_fermee_pressed() -> void:
	if not dialogue_actif:
		charger_partition("direction_exterieur")

func _on_aiguille_hippopotame_pressed() -> void:
	if not dialogue_actif:
		if not Data.bloc_de_glace:
			$succes.play()
			$aiguille_hippopotame.visible = false
			Data.sac_hippopotame = true

func _on_glace_pressed() -> void:
	if not dialogue_actif:
		$son_glace.play()
		afficher_message("Vous : Cette fontaine est completement givree ! (S)")

func _on_salle_attente_pressed() -> void:
	if not dialogue_actif:
		get_tree().change_scene_to_file("res://Salle_Attente.tscn")
