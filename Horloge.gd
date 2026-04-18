extends Node2D

@onready var shader = material as ShaderMaterial

func _ready() -> void:
	$aiguille_hippopotame.visible = false
	$aiguille_papillon.visible = false
	$aiguille_chat.visible = false
	$aiguille_lesard.visible = false
	
	$indice_par.visible = false
	$indice_moi.visible = false
	$indice_ligne.visible = false
	
	if Data.lumiere == false:
		$ombre.visible = true
		$indice_delimitation.visible = true
		if Data.aiguille_lesard:
			$aiguille_lesard.visible = true
	else:
		$ombre.visible = false
		$aiguille_lesard.visible = false
		
	if Data.aiguille_chat:
		$aiguille_chat.visible = true
	if Data.aiguille_papillon:
		$aiguille_papillon.visible = true
	if Data.aiguille_hippopotame:
		$aiguille_hippopotame.visible = true
	
	# Gestion de l'inventaire (la malette) :
	$sac_hippopotame.visible = false
	$sac_papillon.visible = false
	$sac_chat.visible = false
	$sac_lesard.visible = false
	
	if Data.decouverte_inventaire == false:
		$bouton_inventaire.visible = true
		$inventaire.visible = false
	else:
		$bouton_inventaire.visible = false
		$inventaire.visible = true
		if Data.sac_hippopotame: $sac_hippopotame.visible = true
		if Data.sac_papillon: $sac_papillon.visible = true
		if Data.sac_chat: $sac_chat.visible = true
		if not Data.lumiere:
			if Data.sac_lesard: $sac_lesard.visible = true
		
	$bouton_enlever_horloge.visible = false
	$bouton_mettre_horloge.visible = false

# Gestion des boutons animaux :
func _on_bouton_lion_pressed(): $son_lion.play()
func _on_bouton_mante_pressed(): $son_mante.play()
func _on_bouton_hippopotame_pressed(): 
	$son_hippopotame.play()
	if not Data.lumiere:
		$indice_ligne.visible = true
		await get_tree().create_timer(1.5).timeout
		$indice_ligne.visible = false
func _on_bouton_poisson_pressed(): $son_poisson.play()
func _on_bouton_araignee_pressed(): 
	$son_araignee.play()
	if not Data.lumiere:
		$indice_moi.visible = true
		await get_tree().create_timer(1.5).timeout
		$indice_moi.visible = false
func _on_bouton_papillon_pressed(): $son_papillon.play()
func _on_bouton_souris_pressed(): $son_souris.play()
func _on_bouton_creniere_pressed(): 
	$son_creniere.play()
	if not Data.lumiere:
		$indice_par.visible = true
		await get_tree().create_timer(1.5).timeout
		$indice_par.visible = false
func _on_bouton_chauve_souris_pressed(): $son_chauve_souris.play()
func _on_bouton_chat_pressed(): $son_chat.play()
func _on_bouton_hippocampe_pressed(): $son_hippocampe.play()
func _on_bouton_lesard_pressed(): $son_lesard.play()

func _on_bouton_inventaire_pressed() -> void:
	Data.decouverte_inventaire = true
	$bouton_inventaire.visible = false
	$inventaire.visible = true
	# il faudra compléter avec toutes les autres aiguilles à l'avenir
	if Data.sac_lesard:
		$sac_lesard.visible = true
	if Data.sac_hippopotame:
		$sac_hippopotame.visible = true
		
	if Data.aiguille_selectionnee != null:
		if Data.aiguille_selectionnee is Object:
			$bouton_enlever_horloge.visible = true

func _on_bouton_enlever_horloge_pressed() -> void:
	var cible = Data.aiguille_selectionnee

	if cible != null:
		var type = cible.type_aiguille 
	
		match type:
			"chat":
				Data.aiguille_chat = false
				Data.sac_chat = true
			"lesard":
				Data.aiguille_lesard = false
				Data.sac_lesard = true
			"papillon":
				Data.aiguille_papillon = false
				Data.sac_papillon = true
			"hippopotame":
				Data.aiguille_hippopotame = false
				Data.sac_hippopotame = true
		
		if cible.has_method("deselectionner"):
			cible.deselectionner()
	
	Data.aiguille_selectionnee = null
	_ready()

func compter_aiguilles():
	var compt = 0
	if Data.aiguille_mante:compt += 1
	if Data.aiguille_hippopotame:compt += 1
	if Data.aiguille_poisson:compt += 1
	if Data.aiguille_araignee:compt += 1
	if Data.aiguille_papillon:compt += 1
	if Data.aiguille_souris:compt += 1
	if Data.aiguille_creniere:compt += 1
	if Data.aiguille_chauve_souris:compt += 1
	if Data.aiguille_chat:compt += 1
	if Data.aiguille_hippocampe:compt += 1
	if Data.aiguille_lion:compt += 1
	if Data.aiguille_lesard:
		if not Data.lumiere:compt += 1
	return compt
	
func _on_bouton_mettre_horloge_pressed() -> void:
	var cible = Data.aiguille_selectionnee
	if cible == null: return
	
	var type = ""
	if cible is Object:
		type = cible.type_aiguille
	else:
		type = cible["type_aiguille"]
		
		# On ne peut pas mettre plus de 3 aiguilles visibles sur l'horloge :
		if compter_aiguilles() < 3:
			match type:
				"chat":
					Data.aiguille_chat = true
					Data.sac_chat = false
				"lesard":
					Data.aiguille_lesard = true
					Data.sac_lesard = false
				"papillon":
					Data.aiguille_papillon = true
					Data.sac_papillon = false
				"hippopotame":
					Data.aiguille_hippopotame = true
					Data.sac_hippopotame = false
		else:
			$echec.play()
	get_tree().call_group("aiguilles", "deselectionner")
	Data.aiguille_selectionnee = null
	_ready()

func selectionner_depuis_sac(nom_animal: String, _bouton_noeud: TextureButton):
	get_tree().call_group("aiguilles", "deselectionner")
	if _bouton_noeud.material is ShaderMaterial:
		_bouton_noeud.material.set_shader_parameter("actif", true)
	Data.aiguille_selectionnee = {"type_aiguille": nom_animal}
	$bouton_mettre_horloge.visible = true
	$bouton_enlever_horloge.visible = false

func deselectionner():
	if shader: 
		shader.set_shader_parameter("actif", false)

func _on_sac_hippopotame_button_down() -> void:
	selectionner_depuis_sac("hippopotame", $sac_hippopotame)

func _on_sac_papillon_button_down() -> void:
	selectionner_depuis_sac("papillon", $sac_papillon)

func _on_sac_chat_button_down() -> void:
	selectionner_depuis_sac("chat", $sac_chat)

func _on_sac_lesard_button_down() -> void:
	selectionner_depuis_sac("lesard", $sac_lesard)

func _on_bouton_retour_pressed() -> void:
	get_tree().change_scene_to_file("res://Salle_Attente.tscn")
