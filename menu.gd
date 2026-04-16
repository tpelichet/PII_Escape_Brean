extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(3.0).timeout
	create_tween().tween_property($ecran_blanc, "modulate:a", 0.0,15.0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func baisser_musique_progressivement(duree: float = 3.0):
	var tween = create_tween()
	tween.tween_property($Musique_accueil, "volume_db", -60.0, duree).set_trans(Tween.TRANS_LINEAR)
	tween.finished.connect(func(): $Musique_accueil.stop())

func _on_jouer_pressed() -> void:
	create_tween().tween_property($ecran_noir, "modulate:a", 1.0, 3.0)
	baisser_musique_progressivement()
	await get_tree().create_timer(3.0).timeout
	get_tree().change_scene_to_file("res://Salle_Attente.tscn")


func _on_quitter_pressed() -> void:
	create_tween().tween_property($ecran_noir, "modulate:a", 1.0, 3.0)
	baisser_musique_progressivement()
	await get_tree().create_timer(3.0).timeout
	get_tree().quit()
