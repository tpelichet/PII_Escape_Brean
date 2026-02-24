extends Node2D

var flash = 0  
var dialogue_actif = false 
var mon_tween : Tween 

@onready var label_dialogue = $CanvasLayer/PanelContainer/MarginContainer/VBoxContainer/Texte/Discussion
@onready var boite_dialogue = $CanvasLayer

func _ready():
	# On cache la boîte de dialogue au démarrage
	boite_dialogue.visible = false
	
	if Data.gm_en_vie == false:
		$gm_normal.visible = false
		$gm_peur.visible = false
		$gm_morte.visible = false
		$horloge.visible = true
	else:
		$horloge.visible = false
		$gm_normal.visible = true

func mourir_mamie():
	$gm_morte.visible = false
	boite_dialogue.visible = false
	Data.gm_en_vie = false 
	$horloge.visible = true
	dialogue_actif = false

func afficher_message(le_texte: String):
	dialogue_actif = true
	boite_dialogue.visible = true
	label_dialogue.text = le_texte
	label_dialogue.visible_ratio = 0.0 
	
	if mon_tween:
		mon_tween.kill()
	
	mon_tween = create_tween()
	var duree = le_texte.length() * 0.04 # vitesse
	mon_tween.tween_property(label_dialogue, "visible_ratio", 1.0, duree)

func _input(event):
	if event.is_action_pressed("touche_x") or (event is InputEventKey and event.keycode == KEY_X):
		if dialogue_actif:
			# Si le texte défile encore, on l'affiche d'un coup
			if label_dialogue.visible_ratio < 1.0:
				if mon_tween:
					mon_tween.kill()
				label_dialogue.visible_ratio = 1.0
			else:
				# Si le texte est fini, on ferme (sauf si c'est le flash 3, géré par le timer)
				if flash < 3:
					fermer_tout_dialogue()

func fermer_tout_dialogue():
	boite_dialogue.visible = false
	dialogue_actif = false

# --- GESTION DES SCÈNES ---

func _on_interrupteur_1_pressed() -> void:
	if dialogue_actif:
		return
	
	flash += 1
	
	match flash:
		1:
			afficher_message("Arrête petit chenapan ! Tu vas finir par griller l'ampoule.")
		2:
			$gm_normal.visible = false
			$gm_peur.visible = true
			afficher_message("C'est pas Versailles ici ! Mon cœur ne va pas tenir...")
		3:
			$gm_peur.visible = false
			$gm_morte.visible = true
			afficher_message("Argh...")
			
			# On attend la fin du texte OU le clic du joueur avant de tuer mamie
			await get_tree().create_timer(3.0).timeout
			mourir_mamie()
			$horloge.visible = true

func _on_couloir_d_0_pressed() -> void:
	if not dialogue_actif:
		get_tree().change_scene_to_file("res://Couloir_D0.tscn")

func _on_couloir_g_0_pressed() -> void:
	if not dialogue_actif:
		get_tree().change_scene_to_file("res://Couloir_G0.tscn")


func _on_porte_dubois_pressed() -> void:
	pass # Replace with function body.

func _on_horloge_pressed() -> void:
	if not dialogue_actif:
		get_tree().change_scene_to_file("res://Horloge.tscn")
