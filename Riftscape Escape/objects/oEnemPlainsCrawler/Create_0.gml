event_inherited();
shoot_cooldown = irandom_range(10, 110);
shoot_delay = 320;
enemyHP = 26.5;
enemSpeed = 2;
baseSpeed = enemSpeed;
damage = 22.5;
bullet_speed = 6.5;

linkTimer = 0;
linkCooldown = 12;
warRuneList = ds_list_create();
maxLinks = 12;
links = [];

searchPlayer();
if (global.difficulty >= 4) {
	damage = 14;
	shoot_delay = 240;
}
