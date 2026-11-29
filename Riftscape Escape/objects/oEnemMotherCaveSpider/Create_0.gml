event_inherited();
enemyHP = 4;
shoot_delay = 90;
on_cooldown = false;
shoot_cooldown = shoot_delay;
enemSpeed = 3.45;
baseSpeed = enemSpeed;
contactDamage = 14.5;
damage = contactDamage;
image_xscale += 1;
image_yscale += 1;
image_blend = c_dkgray;
count = irandom_range(4, 8);
spiderArray = [oEnemSpider, oEnemCaveSpider, oEnemExplosiveSpider];
if (global.difficulty >= 4) {
	damage = 18;
	shoot_delay = 65;
	count += 2;
	image_xscale += 0.5;
	image_yscale += 0.5;
}