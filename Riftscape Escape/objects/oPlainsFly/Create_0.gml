event_inherited();
shoot_cooldown = irandom_range(10, 110);
shoot_delay = 110;
enemyHP = 3;
enemSpeed = 0.8;
baseSpeed = enemSpeed;
damage = 10.5;
bullet_speed = 6.5;
searchPlayer();
isDashing = false;
dashDuration = 32;
dashTimer = 0;
dashSpeed = 4.2;
dashDir = 0;
flying = true;
if (layer_get_name(layer) != "Flying") {
	layer = layer_get_id("Flying");
}
baseXscale = 3;
baseYscale = 3;
maxDist = 256;
if (global.difficulty >= 4) {
	shoot_delay = 55;
	dashDuration = 20;
	dashSpeed = 8;
	damage = 15;
}