event_inherited();
enemyHP = 7.6;
shoot_delay = 90;
on_cooldown = false;
shoot_cooldown = shoot_delay;
enemSpeed = 3.45;
baseSpeed = enemSpeed;
contactDamage = 14.5;
damage = contactDamage;
baseXscale += 1;
baseYscale += 1;
image_blend = c_dkgray;
count = irandom_range(4, 8);
spiderArray = [oEnemSpider, oEnemCaveSpider, oEnemExplosiveSpider];
if (global.difficulty >= 4) {
	damage = 18;
	shoot_delay = 65;
	count += 2;
	baseXscale += 0.5;
	baseYscale += 0.5;
}