event_inherited();
host = noone;
shoot_cooldown = irandom_range(10, 110);
shoot_delay = 110;
enemyHP = 3;
enemSpeed = 1.3;
baseSpeed = enemSpeed;
damage = 10.5;
bullet_speed = 6.5;
searchPlayer();
isDashing = false;
dashDuration = 48;
dashTimer = 0;
dashSpeed = 8;
dashDir = 0;
flying = true;
if (layer_get_name(layer) != "Flying") {
	layer = layer_get_id("Flying");
}
maxDist = 256;
if (global.difficulty >= 4) {
	shoot_delay = 55;
	dashDuration = 40;
	dashSpeed = 18;
	damage = 15;
}
yesSirE = false;
ouchApplied = false;