extends Node
class_name Data

# Variables de tout l'HOPITAL :
static var lumiere = true
static var bonbon_menthe = 0
static var bonbon_caramel = 0
static var bonbon_pomme = 0
static var bonbon_orange = 0
static var bonbon_fraise = 0

# Variables salle d'attente :
static var gm_en_vie = true
static var dialogue_gm_1 = false
static var choix_Lisa = false
static var porte_Dubois0_ouverte = false

# Variables reception :
static var dialogue_recep_jour = false
static var bloc_de_glace = true

# Variables HORLOGE :
static var decouverte_inventaire = false
# Angles des aiguilles sur l'horloge :
static var angle_mante = 0
static var angle_hippopotame = PI/6
static var angle_poisson = 2*PI/6
static var angle_araignee = 3*PI/6
static var angle_papillon = 11*PI/6
static var angle_souris = 5*PI/6
static var angle_creniere = 6*PI/6
static var angle_chauve_souris = 7*PI/6
static var angle_chat = 11.95*PI/6
static var angle_hippocampe = 9*PI/6
static var angle_lesard = 10*PI/6
static var angle_lion = 11*PI/6
# Aiguilles sur l'horloge :
static var aiguille_mante = false
static var aiguille_hippopotame = false
static var aiguille_poisson = false
static var aiguille_araignee = false
static var aiguille_papillon = true
static var aiguille_souris = false
static var aiguille_creniere = false
static var aiguille_chauve_souris = false
static var aiguille_chat = true
static var aiguille_hippocampe = false
static var aiguille_lesard = false
static var aiguille_lion = false
# Aiguilles dans le sac :
static var sac_mante = false
static var sac_hippopotame = false
static var sac_poisson = false
static var sac_araignee = false
static var sac_papillon = false
static var sac_souris = false
static var sac_creniere = false
static var sac_chauve_souris = false
static var sac_chat = false
static var sac_hippocampe = false
static var sac_lesard = false
static var sac_lion = false

static var aiguille_selectionnee = false

# Fonction de rénitialisation de toutes les variables de l'hôpital si un joueur veut faire une nouvelle partie :
static func reset_partie() : 
	# Variables de tout l'HOPITAL :
	lumiere = true
	bonbon_menthe = 0
	bonbon_caramel = 0
	bonbon_pomme = 0
	bonbon_orange = 0
	bonbon_fraise = 0

	# Variables salle d'attente :
	gm_en_vie = true
	dialogue_gm_1 = false
	choix_Lisa = false
	porte_Dubois0_ouverte = false

	# Variables reception :
	dialogue_recep_jour = false
	bloc_de_glace = true

	# Variables HORLOGE :
	decouverte_inventaire = false
	# Angles des aiguilles sur l'horloge :
	angle_mante = 0
	angle_hippopotame = PI/6
	angle_poisson = 2*PI/6
	angle_araignee = 3*PI/6
	angle_papillon = 11*PI/6
	angle_souris = 5*PI/6
	angle_creniere = 6*PI/6
	angle_chauve_souris = 7*PI/6
	angle_chat = 11.95*PI/6
	angle_hippocampe = 9*PI/6
	angle_lesard = 10*PI/6
	angle_lion = 11*PI/6
	# Aiguilles sur l'horloge :
	aiguille_mante = false
	aiguille_hippopotame = false
	aiguille_poisson = false
	aiguille_araignee = false
	aiguille_papillon = true
	aiguille_souris = false
	aiguille_creniere = false
	aiguille_chauve_souris = false
	aiguille_chat = true
	aiguille_hippocampe = false
	aiguille_lesard = false
	aiguille_lion = false
	# Aiguilles dans le sac :
	sac_mante = false
	sac_hippopotame = false
	sac_poisson = false
	sac_araignee = false
	sac_papillon = false
	sac_souris = false
	sac_creniere = false
	sac_chauve_souris = false
	sac_chat = false
	sac_hippocampe = false
	sac_lesard = false
	sac_lion = false

	aiguille_selectionnee = false
