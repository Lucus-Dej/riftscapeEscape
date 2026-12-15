event_inherited();
shoot_cooldown = irandom_range(10, 100);
shoot_delay = 120;
 enemyHP = 16.8;
enemSpeed = 2.2;
bullet_speed = 6.5;
baseSpeed = enemSpeed;
fireToggle = false;
damage = 35;
searchPlayer();
if (global.difficulty >= 4) {
	damage = 42.5;
	shoot_delay = 105;
}
baseXscale = 2;
baseYscale = 2;