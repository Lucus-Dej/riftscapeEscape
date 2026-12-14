// Inherit the parent event
event_inherited();

if (variable_instance_exists(other, "invincible")) {
	 if (other.invincible) {
		exit; 
	 }
}

callDOT(other, 0.3+(global.playerEssence-5)*0.2, 6+global.playerLife, 12, dotType.blood, oSword);

if (oItemManager.hasPoisonCharm) {
	callDOT(other, damage*0.04, 12, 12, dotType.poison, oTruePlayer);
}