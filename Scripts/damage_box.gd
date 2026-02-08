extends Area2D

# Referenca koju postavljaš u Inspectoru
@export var health_component: Node2D

func _ready() -> void:
	# Ako si zaboravio da povežeš u Inspectoru, skripta će sama probati
	# da nađe EnemyHealth čvor kod roditelja.
	if not health_component:
		health_component = get_parent().get_node_or_null("HealthComponent")
		print(health_component)

# Funkcija koju poziva tvoj igrač iz svoje skripte
func apply_damage(amount: int):
	if health_component:
		# Smanjujemo HP (ovo aktivira setter u tvojoj EnemyHealth skripti)
		health_component.health -= amount
		
		# Pozivamo tvoj tajmer za besmrtnost
		health_component.set_temporary_immortality(0.2)
	else:
		push_warning("Hurtbox na " + owner.name + " nema dodeljen EnemyHealth!")
