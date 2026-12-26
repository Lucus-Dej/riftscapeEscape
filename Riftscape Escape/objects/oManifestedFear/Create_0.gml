event_inherited();
shoot_cooldown = irandom_range(10, 110);
shoot_delay = 110;
enemyHP = 1.3;
enemSpeed = 0;
invincible = true;
contactIframe = 120;
windUpTimer = contactIframe;
windUpMax = windUpTimer;
baseSpeed = enemSpeed;
damage = 1;
doDot = true;
dotDmg = 3;
dotTicks = 12;
dotDelay = 12;
dotT = dotType.ice;
bullet_speed = 6.5;
searchPlayer();
isDashing = false;
dashDuration = 32;
dashTimer = 0;
dashSpeed = 8.2;
dashDir = 0;
isLightExcluded = true;
denyHP = true;
flying = true;
if (layer_get_name(layer) != "Flying") {
	layer = layer_get_id("Flying");
}
maxDist = 256;
if (global.difficulty >= 4) {
	contactIframe = 32;
	windUpTimer = contactIframe;
	windUpMax = windUpTimer;
}
xScaleBonus = 1;
yScaleBonus = 1;
audio_play_sound_at(aGhostScream, x, y, 0, global.maxHearingDist, global.dropOffStarting, global.audioMultiplier, false, 1, global.sfxAudio)