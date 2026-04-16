extends Node2D 

# VARIABLES DE LA SALLE : 
var ascenseur_ouvert = false

# Called when the node enters the scene tree for the first time.
func _ready():
	ascenseur_ouvert = false
	$ascenseur_int.visible = false
	$bouton_ascenseur_appele.visible = false
	$ecran_attente_ascenseur_1.visible = false
	$ecran_attente_ascenseur_2.visible = false
	$ecran_attente_ascenseur_3.visible = false
	if Data.lumiere == false:
		$tableau_lezard.visible = true
		$ombre.visible = true
		if not Data.aiguille_lesard and not Data.sac_lesard :
			$aiguille_lesard.visible = true
		else:
			$aiguille_lesard.visible = false
	else:
		$tableau_lezard.visible = false
		$aiguille_lesard.visible = false
		$ombre.visible = false

func _on_salle_attente_pressed() -> void:
	get_tree().change_scene_to_file("res://Salle_Attente.tscn")
	

func _on_bouton_ascenseur_pressed() -> void:
	$bouton_ascenseur_appele.visible = true
	$ecran_attente_ascenseur_1.visible = true
	await get_tree().create_timer(1.2).timeout
	$ecran_attente_ascenseur_1.visible = false
	$ecran_attente_ascenseur_2.visible = true
	$bouton_ascenseur_appele.visible = false
	await get_tree().create_timer(1.2).timeout
	$ecran_attente_ascenseur_2.visible = false
	$ecran_attente_ascenseur_3.visible = true
	$bouton_ascenseur_appele.visible = true
	await get_tree().create_timer(1.2).timeout
	$ascenseur_int.visible = true
	$feuille_indice_final.visible = true
	$feuille_indice_lesard.visible = true
	$main_sang.visible = true
	ascenseur_ouvert = true
	await get_tree().create_timer(0.5).timeout
	$bouton_ascenseur_appele.visible = false
	$ecran_attente_ascenseur_3.visible = false
	await get_tree().create_timer(2.5).timeout
	$ascenseur_int.visible = false
	$feuille_indice_final.visible = false
	$feuille_indice_lesard.visible = false
	$main_sang.visible = false
	ascenseur_ouvert = false
	
	
func _on_ascenseur_int_pressed() -> void:
	if ascenseur_ouvert == true:
		get_tree().change_scene_to_file("res://Ascenseur_int.tscn")

func _on_aiguille_lesard_pressed() -> void:
	$succes.play()
	$aiguille_lesard.visible = false
	Data.sac_lesard = true
