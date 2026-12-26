event_inherited();
 enemyHP = 12.1;
shoot_delay = 75;
on_cooldown = false;
bite_timer = shoot_delay;
enemSpeed = 3.45;
baseSpeed = enemSpeed;
damage = 16.5;
contactDamage = damage;
doDot = true;
dotDmg = 1.5;
dotTicks = 12;
dotDelay = 12;
dotT = dotType.ice;
if (global.difficulty >= 4) {
	damage = 18;
	enemSpeed += 0.85;
}
