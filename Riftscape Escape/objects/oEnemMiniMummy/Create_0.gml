event_inherited();
shoot_cooldown = irandom_range(10, 110);
shoot_delay = 160;
enemyHP = 10.5;
enemSpeed = 2.2;
baseSpeed = enemSpeed;
damage = 22.5;
bullet_speed = 6.5;
searchPlayer();
if (global.difficulty >= 4) {
	damage = 14;
	shoot_delay = 110;
}
