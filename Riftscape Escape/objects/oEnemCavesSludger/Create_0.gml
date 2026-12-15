event_inherited();
shoot_cooldown = irandom_range(10, 110);
shoot_delay = 160;
enemyHP = 6.4;
enemSpeed = 1.7;
baseSpeed = enemSpeed;
damage = 13.5;
bullet_speed = 4.1;
speedBoost = 0;
searchPlayer();
if (global.difficulty >= 4) {
	shoot_delay = 90;
	damage = 16;
	bullet_speed = 5;
}