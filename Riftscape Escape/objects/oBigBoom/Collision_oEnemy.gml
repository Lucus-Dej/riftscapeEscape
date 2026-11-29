if (!array_contains(damageArray, other.id)) {
	array_push(damageArray, other.id)
	enemyTakeDamage(damage, other,,true);
}