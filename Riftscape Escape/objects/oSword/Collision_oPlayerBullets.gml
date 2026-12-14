if (!other.parried && oPlayerManager.hasSwordTime && other.canParry && other.object_index != oSwordLife) {
	audio_play_sound_at(aPlayerBoom, x, y, 0, 0, 0, 0, 0, 2, global.sfxAudio);
	instance_create_layer(x, y, "Instances", oBoom)
	parryBullet = instance_create_layer(x, y, "Instances", global.chosenBullet)
	parryBullet.parried = true;
	parryBullet.direction = point_direction(x, y, mouse_x, mouse_y);
	parryBullet.speed = other.speed*2;
	parryBullet.damage = global.playerDamage + global.playerDamage;
	if (oItemManager.hasPoisonCharm) {
		parryBullet.checkDot = true;
		parryBullet.dotDmg = damage*0.05;
		parryBullet.dotTicks = 6 + global.playerEssence*0.5;
		parryBullet.dotDelay = 12;
		parryBullet.dotElement = dotType.poison;
	}
	instance_destroy(other);
}