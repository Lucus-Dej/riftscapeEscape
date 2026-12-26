// Inherit the parent event
event_inherited();
damage = global.playerDamage*0.6 + oPlayerManager.swordDmgBonus + sqrt(global.playerEssence) * 0.45;
parried = true;