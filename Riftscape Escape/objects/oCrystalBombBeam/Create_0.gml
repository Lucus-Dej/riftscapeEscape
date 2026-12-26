spread = true;
spreadSpeed = 1;
damage = (1 + global.playerDamage * 1.5 +(sqrt(global.playerTime*1.2)) * 1.8)*0.6;
image_angle = dir;
if (blood) {
	sprite_index = sBloodBombBeam;
	damage *= 0.4;
	damage *= global.playerEssence*0.2;
}
existance = 30;
damageArray = [];
damageTimerArray = [];
dmgRefreshTime = 20;