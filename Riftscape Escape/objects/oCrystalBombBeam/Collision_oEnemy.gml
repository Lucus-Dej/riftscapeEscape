if (!array_contains(damageArray, other.id)) {
	show_debug_message("LASER DEALING DAMAGE")
	enemyTakeDamage(damage*0.1, other,,,damageType.bomb);
	array_push(damageArray, other.id);
	array_push(damageTimerArray, 0);
	
	
}