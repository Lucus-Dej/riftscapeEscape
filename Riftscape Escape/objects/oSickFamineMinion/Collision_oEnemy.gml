if (primed && !array_contains(damageArray, other.id) && !other.sub) {
	enemyTakeDamage(damage, other);
	array_push(damageArray, other.id);
	array_push(damageTimerArray, 0);
	accelSpeed += 0.25;
	if (mode == SICKLEMODE.attacking && famPower < baseCooldown*1.1) {
		with (oSickFamineMinion) {
			famPower += 6;
		}
		
	}
	missCount = 0;
	
}