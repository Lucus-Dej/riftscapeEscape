event_inherited();
shoot_cooldown = irandom_range(10, 110);
shoot_delay = 80;
enemyHP = 22;
enemSpeed = 0.1;
baseSpeed = enemSpeed;
damage = 9;
doDot = true;
dotDmg = 3;
dotTicks = 6;
dotDelay = 5;
dotT = dotType.fire;
bullet_speed = 6.5;
searchPlayer();

maxDist = 256;

xScaleBonus = 1;
yScaleBonus = 1;

warmthPowerCap = 60;
warmthPower = 20;
warmthTargetArray = [];
warmthDistCheck = 320;
if (global.difficulty >= 4) {
	shoot_delay = 60;
	warmthDistCheck = 480;
	damage = 15;
	warmthPowerCap = 70;
	warmthPower = 35;
}