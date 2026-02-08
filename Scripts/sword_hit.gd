extends Area2D

func _on_area_entered(area: Area2D) -> void:
	# 'area' je onaj boks neprijatelja u koji smo udarili (njegov DamageBox)
	# Njegov roditelj (parent) je neprijatelj koji ima HealthComponent
	var enemy = area.get_parent()
	var health = enemy.get_node_or_null("HealthComponent")
	
	if health:
		health.health -= 1
		health.set_temporary_immortality(0.2)
		
		if enemy.has_method("apply_knockback"):
			enemy.apply_knockback(global_position)
			
		print("Udarac u: ", enemy.name, " HP: ", health.health)
