extends TextureButton

var clic_aiguille = false
var type_aiguille = "" 

@onready var enlever = $"../bouton_enlever_horloge"
@onready var mettre = $"../bouton_mettre_horloge"
@onready var centre = $"../centre_horloge"
@onready var son_porte = $"../son_porte_ouverte"
@onready var shader = material as ShaderMaterial

func _ready() -> void:
	type_aiguille = name.split("_")[1]
	match type_aiguille:
		"chat": rotation = Data.angle_chat
		"lesard": rotation = Data.angle_lesard
		"papillon": rotation = Data.angle_papillon
		"hippopotame": rotation = Data.angle_hippopotame
	if shader: 
		shader.set_shader_parameter("actif", false)

# Fonction pour faire tourner l'aiguille en direct : 
func _process(_delta: float) -> void:
	if clic_aiguille:
		var pos_souris = get_global_mouse_position()
		var centre_pos = centre.global_position
		var direction = pos_souris - centre_pos
		
		if direction.length() > 5:
			var angle = atan2(direction.y, direction.x)
			rotation = angle + PI/2
			
			match type_aiguille:
				"chat": Data.angle_chat = rotation
				"lesard": Data.angle_lesard = rotation
				"papillon": Data.angle_papillon = rotation
				"hippopotame": Data.angle_hippopotame = rotation

# Sélectionner l'aiguille et y mettre un shader :
func _on_button_down() -> void:
	clic_aiguille = true
	get_tree().call_group("aiguilles", "deselectionner")
	if shader: 
		shader.set_shader_parameter("actif", true)
	Data.aiguille_selectionnee = self 
	if Data.decouverte_inventaire:
		mettre.visible = false
		enlever.visible = true

# Lacher l'aiguille et vérifier si la porte est ouverte :
func _on_button_up() -> void:
	if (-0.3*PI/6 < Data.angle_lesard) and (Data.angle_lesard < 0.3*PI/6) and (6.7*PI/6 < Data.angle_papillon) and (Data.angle_papillon < 7.3*PI/6) and (8.7*PI/6 < Data.angle_chat) and (Data.angle_chat < 9.5*PI/6) and (1.7*PI/6 < Data.angle_hippopotame) and (Data.angle_hippopotame < 2.3*PI/6):
		son_porte.play()
	clic_aiguille = false

func deselectionner():
	if shader: 
		shader.set_shader_parameter("actif", false)
