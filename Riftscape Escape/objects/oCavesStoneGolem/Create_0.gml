event_inherited();
shoot_cooldown = irandom_range(10, 110);
shoot_delay = 160;
enemyHP = 8.1;
enemSpeed = 6.4;
baseSpeed = enemSpeed;
damage = 18.5;
bullet_speed = 7.2;
searchPlayer();
image_speed = 0;
rageTimer = 0;
rageBreak = 300;
halfRaged = false;
fullRaged = false;
baseXscale = 2;
baseYscale = 2;
if (global.difficulty >= 4) {
	damage = 22.5;
	shoot_delay = 110;
	rageBreak = 220;
	enemSpeed += 1.5;
	baseSpeed = enemSpeed;
	initalSpeed = enemSpeed;
}