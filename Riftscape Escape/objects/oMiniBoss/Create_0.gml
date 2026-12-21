event_inherited();
shoot_cooldown = irandom_range(10, 25);
shoot_delay = 85;
angle = 10;
recoil_cooldown = 12;
fire_duration = 6;
fire_timer = fire_duration;
recoil_timer = 0;
enemyHP = 6.2;
enemSpeed = 1.6;
baseSpeed = enemSpeed;
base_enemSpeed = enemSpeed;
damage = 14.5;
batArray = [oEnemExplosiveBat, oEnemBat]
bullet_speed = 6;
angleAdd = 0;
image_speed = 0.4;
flying = true;
if (layer_get_name(layer) != "Flying") {
	layer = layer_get_id("Flying");
}
if (global.difficulty >= 4) {
	recoil_cooldown = 6;
	damage = 16.5;
	shoot_delay = 65;
	bullet_speed = 8;
}
