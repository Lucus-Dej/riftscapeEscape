event_inherited();
shoot_cooldown = irandom_range(10, 110);
shoot_delay = 160;
enemyHP = 6;
enemSpeed = 8.4;
baseSpeed = enemSpeed;
damage = 7.5;
contactDamage = 60;
bullet_speed = 9.2;
searchPlayer();
image_speed = 0;
rageTimer = 0;
rageBreak = 300;
halfRaged = false;
fullRaged = false;
baseXscale = 2;
baseYscale = 2;

if (global.difficulty >= 4) {
	damage = 8.5;
	shoot_delay = 110
	enemSpeed += 1.5;
	baseSpeed = enemSpeed;
	initalSpeed = enemSpeed;
}
tempAlpha = 0.01;
isLightExcluded = true