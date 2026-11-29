event_inherited();
 enemyHP = 1.1;
shoot_delay = 75;
on_cooldown = false;
bite_timer = shoot_delay;
enemSpeed = 3.45;
baseSpeed = enemSpeed;
damage = 16.5;
contactDamage = damage;
if (global.difficulty >= 4) {
	damage = 18;
	enemSpeed += 0.85;
}