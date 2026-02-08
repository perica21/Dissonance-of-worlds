extends CharacterBody2D

# --- VARIJABLE ---
@onready var sprite = $AnimatedSprite2D
@onready var edge_check = $WorldCollision/RayCast2D
@onready var health_comp = $HealthComponent

@export var speed = 200.0
@export var respawn_time: float = 5.0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var player = null
var is_dead: bool = false
var start_position: Vector2

func _ready() -> void:
	start_position = global_position
	# Prvi pokušaj nalaženja igrača
	player = get_tree().get_first_node_in_group("player")
	
	if health_comp:
		health_comp.health_depleted.connect(_on_death)

func _physics_process(delta: float) -> void:
	if is_dead: return

	# GRAVITACIJA
	if not is_on_floor():
		velocity.y += gravity * delta

	# TRAŽENJE IGRAČA U FREJMU
	# Ako je igrač poginuo ili nije nađen na startu, stalno ga tražimo
	if not player or not is_instance_valid(player):
		player = get_tree().get_first_node_in_group("player")
		velocity.x = 0 # Stoji dok te ne nađe
	else:
		# LOGIKA POTERE (samo ako je igrač nađen)
		var diff = player.global_position - global_position
		var y_diff = abs(diff.y) 
		
		# USLOV ZA PRACENJE
		if y_diff <= 1000.0:
			var direction = sign(diff.x)
			
			# Okretanje
			sprite.flip_h = (direction > 0)
			edge_check.position.x = direction * 25
			
			# Kretanje sa proverom ivice
			if edge_check.is_colliding():
				velocity.x = direction * speed
			else:
				velocity.x = 0
		else:
			# Ako je igrač previše visoko ili nisko, Blop stane
			velocity.x = 0
	
	move_and_slide()

# --- FUNKCIJA ZA SMRT ---
func _on_death():
	if is_dead: return
	is_dead = true
	visible = false
	velocity = Vector2.ZERO
	
	# Gašenje sudara (WorldCollision je sam po sebi Shape)
	var world_col = get_node_or_null("WorldCollision")
	if world_col: world_col.set_deferred("disabled", true)
	
	var damage_shape = get_node_or_null("DamageBox/CollisionShape2D")
	if damage_shape: damage_shape.set_deferred("disabled", true)

	var hit_shape = get_node_or_null("HitBox/CollisionShape2D")
	if hit_shape: hit_shape.set_deferred("disabled", true)

	await get_tree().create_timer(respawn_time).timeout
	respawn()

func respawn():
	global_position = start_position
	is_dead = false
	visible = true
	
	if health_comp:
		health_comp.health = health_comp.max_health
	
	# Vraćanje sudara
	var world_col = get_node_or_null("WorldCollision")
	if world_col: world_col.set_deferred("disabled", false)
		
	var damage_shape = get_node_or_null("DamageBox/CollisionShape2D")
	if damage_shape: damage_shape.set_deferred("disabled", false)
		
	var hit_shape = get_node_or_null("HitBox/CollisionShape2D")
	if hit_shape: hit_shape.set_deferred("disabled", false)
