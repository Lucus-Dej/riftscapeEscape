// Inherit the parent event
event_inherited();

shoot_cooldown = irandom_range(10, 100);
xScaleBonus = 0;
yScaleBonus = 0;
maxScaleBonus = 6;
shoot_delay = 160;
enemyHP = 22.5;
enemSpeed = 3;
bullet_speed = 11;
baseSpeed = enemSpeed;
damage = 35;
searchPlayer();
chargeCooldown = 18;
chargeTime = chargeCooldown;
modifiedAlpha = 1;
if (global.difficulty >= 4) {
	damage = 42;
	shoot_delay = 110;
	bullet_speed = 18;
}
