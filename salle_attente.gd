extends Node2D

# VARIABLES RENITIALISEES :
var flash = 0  
var dialogue_actif = false 
var mon_tween : Tween 
var choix = false

# VARIABLES DE GESTION DES PARTITIONS :
var partition = []
var etape_actuelle = 0
var nom_du_choix = "" 

# SCENARIO DE LA SCENE :
var scenarios = {
	"discuter_gm": [
		{"type": "message", "quoi": "Mamie : J’espere que l’operation de Lisa s’est bien passee. Ca m’inquiete que tes parents ne soient toujours pas ressortis. (S)"},
		{"type": "message", "quoi": "Mamie : Pauvre petit lapin ... le temps doit te sembler bien long. (S)"},
		{"type": "message", "quoi": "Mamie : Attend ! J'ai peut etre quelque chose pour toi. (S)"},
		{"type": "message", "quoi": "Mamie : Ah ! Voila ! (S)"},
		{"type": "message", "quoi": "Mamie : Un petit bonbon pour patienter ? (S)"},
		{"type": "choix_double", "nom": "choix_bonbon", "quoi": "Oui (A) --------- Demander si je peux aller voir Lisa (Z)"}
	],
	"discuter_gm_bis": [
		{"type": "message", "quoi": "Mamie : Cette horloge t'intrigue ? (S)"},
		{"type": "message", "quoi": "Mamie : Tu sais petit, le temps est un concept bien subjectif. (S)"},
		{"type": "message", "quoi": "Mamie : A ton age, on s'agace vite et on s'emerveille de tout. N'importe quel cretin peut trouver de quoi occuper sa petite cervelle. (S)"},
		{"type": "message", "quoi": "Mamie : Mais plus tu vielli, plus tu dois user de creativite pour te sentir exister. Pour trouver le sens face a cette grande mascarade. (S)"},
		{"type": "message", "quoi": "Mamie : Et je sais de quoi je parle ! Du haut de mes 156 ans, j'en ai vu des vertes et des pas mures. (S)"},
		{"type": "message", "quoi": "Mamie : Par exemple, la naissance de ton pere quand j'avais 17 ans a failli m'achever. (S)"},
		{"type": "message", "quoi": "Mamie : Bon tu te fiches mon histoire. De toute maniere je te l'ai deja racconter trop de fois. Je crois quoi que je commence a radoter. J'espere ne pas finir comme ton pere. Son cas m'attriste profondement. (S)"}
	],
	"choix_bonbon_oui": [
		{"type": "message", "quoi": "Mamie : Tu veux quel parfum ? (S)"},
		{"type": "choix_triple", "nom": "choix_bonbon_parfum", "quoi": "Menthe (A) ----- Caramel (Z) ----- Pomme (E)"}
	],
	"choix_bonbon_non": [
		{"type": "message", "quoi": "Mamie : Oui bien sur ! Ne traîne pas trop par contre, je ne veux pas te chercher dans tout l’hopital comme la dernière fois ! (S)"}
	],
	"choix_porte": [
		{"type": "choix_double", "nom": "choix_ecouter_toquer", "quoi": "Ecouter (A) --------- Toquer (Z)"}
	],
	"choix_porte_fermee": [
		{"type": "message", "quoi": "Vous : Pas moyen d'ouvrir cette porte. Si seulement j'avais la cle ... (S)"}
	],
	"choix_toquer": [
		{"type": "action",  "nom": "ouvrir_porte"},
		{"type": "message", "quoi": "Docteur : Bonjour Ben. Nous avons fini. Tu vas enfin pouvoir rentrer avec tes parents. (S)"},
		{"type": "message", "quoi": "Maman : Oh desole mon petit Ben, tu dois attendre depuis si longtemps ! Nous allons rentrer a la maison. Papa et moi devons te parler de quelque chose d'important. (S)"},
		{"type": "choix_double", "nom": "choix_parents_lisa", "quoi": "Suivre mes parents (A) --------- Demander si je peux aller dire aurevoir a Lisa (Z)"}
	],
	"ecouter_gm_vie": [
		{"type": "message", "quoi": "Mamie : Petit impoli ! Retourne t'asseoir ! (S)"}
	],
	"ecouter_gm_morte": [
		{"type": "message", "quoi": "Docteur : La derniere operation s’est tres mal passee. J'ai bien peur qu'il faille lui dire au-revoir. (S)"},
		{"type": "message", "quoi": "Maman : N’y a-t-il pas un espoir meme infime ? (S)"},
		{"type": "message", "quoi": "Docteur : Les chances d’amelioration sont minimes maintenant. Le cancer à malheureusement bien avance et ça ne serait que vous faire miroiter l’impossible que de vous faire laisser esperer. (S)"},
		{"type": "message", "quoi": "Docteur : Le foyer du cancers se trouve au niveau de l’hypocampe, un lieu extremement sensible et difficile d’acces. De plus, de nombreuses metastases se sont reveillees, ... (S)"},
		{"type": "message", "quoi": "Docteur : Lisa s’est deja bien battue mais malgres tous les efforts de nos equipes, le pire scenario est arrive. (S)"},
		{"type": "message", "quoi": "Maman : ... qu’est-ce qu’on va dire a Ben ? (S)"},
		{"type": "action",  "nom": "ouvrir_porte"}, 
		{"type": "message", "quoi": "Docteur : Bonjour Ben. Que fais tu ici ? Bon, tu vas enfin pouvoir rentrer avec tes parents. (S)"},
		{"type": "message", "quoi": "Maman : Tu as toutes tes affaires mon Benichoup ? Aller, on file ! (S)"},
		{"type": "choix_double", "nom": "choix_parents_lisa", "quoi": "Suivre mes parents (A) --------- Demander si je peux aller dire aurevoir a Lisa (Z)"}
	],
	"choix_Lisa": [
		{"type": "message", "quoi": "Maman : C'est d'accord mais fais vite. Nous t'attendons a la voiture avec Papa. (S)"},
		{"type": "action", "nom": "direction_Lisa"}
	],
	"choix_Parents":[
		{"type": "action",  "nom": "direction_Exterieur"}
	]
}

# chemins pour simplifier l'accès aux dialogues :
@onready var label_dialogue = $CanvasLayer/PanelContainer/MarginContainer/Ligne/Discussion
@onready var boite_dialogue = $CanvasLayer

# OBJETS VISIBLES RETABLIS :
func _ready():
	boite_dialogue.visible = false
	$porte_ouverte.visible = false
	
	$aiguille_hippopotame.visible = false
	$aiguille_papillon.visible = false
	$aiguille_chat.visible = false
	$aiguille_lesard.visible = false
	
	if Data.lumiere == false:
		$ombre.visible = true
		if Data.aiguille_lesard:
			$aiguille_lesard.visible = true
	else:
		$ombre.visible = false
		$aiguille_lesard.visible = false
	
	if Data.aiguille_chat :
		$aiguille_chat.visible = true
	if Data.aiguille_papillon :
		$aiguille_papillon.visible = true
	if Data.aiguille_hippopotame :
		$aiguille_hippopotame.visible = true
	
	if Data.gm_en_vie == false:
		$gm_normal.visible = false
		$gm_peur.visible = false
		$gm_morte.visible = false
	else:
		$gm_normal.visible = true
	
	if (-0.3*PI/6 < Data.angle_lesard) and (Data.angle_lesard < 0.3*PI/6) and (6.7*PI/6 < Data.angle_papillon) and (Data.angle_papillon < 7.3*PI/6) and (8.7*PI/6 < Data.angle_chat) and (Data.angle_chat < 9.3*PI/6) and (1.7*PI/6 < Data.angle_hippopotame) and (Data.angle_hippopotame < 2.3*PI/6):
		Data.porte_Dubois0_ouverte = true
		$porte_Dubois.visible = false
		$porte_Dubois0_ouverte.visible = true
	else:
		Data.porte_Dubois0_ouverte = false
		$porte_Dubois.visible = true
		$porte_Dubois0_ouverte.visible = false

# FONCTION DE GESTION DES MESSAGES :
func afficher_message(le_texte: String):
	dialogue_actif = true
	boite_dialogue.visible = true
	
	var orange = "[color=ffe279]"
	var bleu = "[color=a1f3ff]"
	var vert = "[color=d4f289]"
	var jaune = "[color=ffe600]"
	var fin_couleur = "[/color]"

	# On remplace chaque touche l'une après l'autre
	var texte_style = le_texte
	texte_style = texte_style.replace("Mamie :", orange  + "Mamie :" + fin_couleur)
	texte_style = texte_style.replace("Docteur :", bleu  + "Docteur :" + fin_couleur)
	texte_style = texte_style.replace("Maman :", vert + "Maman :" + fin_couleur)
	texte_style = texte_style.replace("(S)", jaune  + "(S)" + fin_couleur)
	texte_style = texte_style.replace("(A)", jaune  + "(A)" + fin_couleur)
	texte_style = texte_style.replace("(Z)", jaune + "(Z)" + fin_couleur)
	texte_style = texte_style.replace("(E)", jaune  + "(E)" + fin_couleur)
	
	# On applique le texte stylisé
	label_dialogue.text = texte_style
	
	# On réinitialise l'affichage des caractères
	label_dialogue.visible_characters = 0
	
	if mon_tween:
		mon_tween.kill()
	
	mon_tween = create_tween()
	var duree = le_texte.length() * 0.02
	
	# On vise le nombre total de caractères REELS (sans les balises)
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
# Petite fonction utilitaire pour changer de partition proprement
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
					$toc_toc.play()
					await get_tree().create_timer(1.5).timeout 
					$son_porte.play()
					await get_tree().create_timer(0.8).timeout 
					$porte_ouverte.visible = true
				"direction_Exterieur":
					create_tween().tween_property($ecran_noir, "modulate:a", 1.0, 2.0)
					await get_tree().create_timer(2.0).timeout
					get_tree().change_scene_to_file("res://Exterieur.tscn")
					return
				"direction_Lisa":
					create_tween().tween_property($ecran_noir, "modulate:a", 1.0, 2.0)
					await get_tree().create_timer(2.0).timeout
					get_tree().change_scene_to_file("res://chambres.tscn")
					return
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
		# ici and event.pressed ne prend que l'appuie de la touche (pas son relachement).
		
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
		
		# Gestion de A :
		if event is InputEventKey and event.keycode == KEY_A:
			match nom_du_choix:
				"choix_bonbon": partition_nommee = "choix_bonbon_oui"
				"choix_ecouter_toquer": 
					if not Data.gm_en_vie:
						Data.choix_Lisa = true
					partition_nommee = "ecouter_gm_vie" if Data.gm_en_vie else "ecouter_gm_morte"
				"choix_parents_lisa": partition_nommee = "choix_Parents"
				"choix_bonbon_parfum": 
					Data.bonbon_menthe +=1
					$succes.play()
					fermer_tout_dialogue()
		
		# Gestion de Z :
		elif event is InputEventKey and event.keycode == KEY_Z:
			match nom_du_choix:
				"choix_bonbon": partition_nommee = "choix_bonbon_non"
				"choix_bonbon_parfum":
					Data.bonbon_caramel +=1
					$succes.play()
					fermer_tout_dialogue()
				"choix_ecouter_toquer": partition_nommee = "choix_toquer"
				"choix_parents_lisa": 
					Data.choix_Lisa = true
					partition_nommee = "choix_Lisa"
		
		# Gestion de E :
		elif event is InputEventKey and event.keycode == KEY_E:
			match nom_du_choix:
				"choix_bonbon_parfum":
					Data.bonbon_pomme +=1
					$succes.play()
					fermer_tout_dialogue()

		# Charger la partition :
		if partition_nommee != "":
			charger_partition(partition_nommee)

# GESTION DES SCÈNES :
func mourir_mamie():
	$gm_morte.visible = false
	boite_dialogue.visible = false
	Data.gm_en_vie = false 
	dialogue_actif = false

# Interrupteur :
func _on_interrupteur_1_pressed() -> void:
	if dialogue_actif:
		return
		
	flash += 1
	Data.lumiere = !Data.lumiere
	
	if Data.lumiere :
		$ombre.visible = false
		$aiguille_lesard.visible = false
	else:
		$ombre.visible = true
		if Data.aiguille_lesard:
			$aiguille_lesard.visible = true
	
	if Data.gm_en_vie == true:
		match flash:
			1:
				if Data.lumiere == false:
					afficher_message("Mamie : Qui a eteind la lumiere ? (S)")
				else:
					flash -=1
					pass
			2:
				pass
			3:
				$gm_normal.visible = false
				$gm_peur.visible = true
				afficher_message("Mamie : Arrete petit chenapan ! Tu vas finir par griller l'ampoule. Rallume maintenant ! (S)")
			4: 
				afficher_message("Mamie : C'est pas Versailles ici ! Mon coeur ne va pas tenir... (S)")
			5:
				$gm_peur.visible = false
				$gm_morte.visible = true
				afficher_message("Mamie : Argh...")
				
				# On attend la fin du texte OU le clic du joueur avant de tuer mamie
				await get_tree().create_timer(2.0).timeout
				mourir_mamie()

# Horloge :
func _on_horloge_pressed() -> void:
	if not dialogue_actif:
		if Data.gm_en_vie == false:
			get_tree().change_scene_to_file("res://Horloge.tscn")
		else:
			afficher_message("Vous : Cette horloge a quelque chose de special. Si seulement je pouvais l'atteindre .. (S)")

# Porte M. Dubois :
func _on_porte_dubois_pressed() -> void:
	if not dialogue_actif:
		if not Data.choix_Lisa:
			charger_partition("choix_porte")
		else:
			charger_partition("choix_porte_fermee")

# GM :
func _on_gm_normal_pressed() -> void:
	if not dialogue_actif:
		if Data.dialogue_gm_1 == false:
			Data.dialogue_gm_1 = true
			charger_partition("discuter_gm")
		else:
			charger_partition("discuter_gm_bis")

# Reception :
func _on_reception_pressed() -> void:
	if not dialogue_actif:
		get_tree().change_scene_to_file("res://Reception.tscn")

# Ascenseur :
func _on_ascenseur_pressed() -> void:
	if not dialogue_actif:
		get_tree().change_scene_to_file("res://Ascenseur_0.tscn")


func _on_porte_dubois_0_ouverte_pressed() -> void:
	if not dialogue_actif:
		dialogue_actif = true
		$musique_fin.play()
		$porte_Dubois0_ouverte.visible = false
		$porte_ouverte_fin.visible = true
		await get_tree().create_timer(9.0).timeout
		create_tween().tween_property($ecran_noir, "modulate:a", 1.0, 1.0)
		$ecran1_fin.visible = true
		await get_tree().create_timer(2.0).timeout
		$ecran1_fin.visible = false
		$ecran2_fin.visible = true
		await get_tree().create_timer(10.0).timeout
		$ecran2_fin.visible = false
		$ecran3_fin.visible = true
		await get_tree().create_timer(8.0).timeout
		dialogue_actif = false
		get_tree().change_scene_to_file("res://menu.tscn")
		
