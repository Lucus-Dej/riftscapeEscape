event_inherited();

enemyHP = 1.0;
shoot_delay = 75;
on_cooldown = false;
bite_timer = shoot_delay;
enemSpeed = 4.45;
baseSpeed = enemSpeed;
damage = 12.5;
contactDamage = damage;
if (global.difficulty >= 4) {
	enemSpeed += 1.45;
	damage = 15;
}