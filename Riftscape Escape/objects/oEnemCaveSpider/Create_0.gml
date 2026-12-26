event_inherited();

enemyHP = 1.3;
shoot_delay = 75;
on_cooldown = false;
bite_timer = shoot_delay;
enemSpeed = 4.45;
baseSpeed = enemSpeed;
damage = 12.5;
contactDamage = damage;
doDot = true;
dotDmg = 3;
dotTicks = 6
dotDelay = 24;
dotT = dotType.poison;
if (global.difficulty >= 4) {
	enemSpeed += 1.45;
	damage = 15;
	dotDmg = 5.5;
}