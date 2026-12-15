event_inherited();
shoot_cooldown = irandom_range(10, 25);
shoot_delay = 135;
recoil_cooldown = 3;
fire_duration = 9;
fire_timer = fire_duration;
recoil_timer = 0;
 enemyHP = 12.4;
on_cooldown = false;

ang = 0;
enemSpeed = 4.45;
baseSpeed = enemSpeed;
damage = 14;
bullet_speed = 5;
playerPercent = 0;
if (global.difficulty >= 4) {
	damage = 18;
	shoot_delay = 110;
}
