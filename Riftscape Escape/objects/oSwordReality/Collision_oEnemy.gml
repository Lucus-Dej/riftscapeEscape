if (!array_contains(damageArray, other.id)) {
	enemyTakeDamage(damage, other,,,damageType.sword);
	array_push(damageArray, other.id);
	array_push(damageTimerArray, 0);
	callDOT(other, 0.3+(global.playerEssence-5)*0.2, 6+global.playerLife, 12, dotType.blood, oSword);
	healPlayer(global.lifesteal + global.playerEssence/5)
	if (oItemManager.hasPoisonCharm) {
		callDOT(other, damage*0.04, 12, 12, dotType.poison, oTruePlayer);
	}
	if (oItemManager.hasLightningCharm) {
		chainLightningAt(damage, id, 64, false)
	}
}