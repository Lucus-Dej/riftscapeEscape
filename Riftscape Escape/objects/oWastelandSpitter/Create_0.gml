// Inherit the parent event
event_inherited();
image_speed = 0;
shoot_cooldown = irandom_range(10, 25);
shoot_delay = 180;
recoil_cooldown = 12;
fire_duration = 3;
fire_timer = fire_duration;
recoil_timer = 4;
 enemyHP = 14.3;

ang = 0;
enemSpeed = 2.4;
baseSpeed = enemSpeed;
damage = 32.5;
bullet_speed = 4;
playerPercent = 0;
if (global.difficulty >= 4) {
	damage = 37;
	shoot_delay = 135;
}
