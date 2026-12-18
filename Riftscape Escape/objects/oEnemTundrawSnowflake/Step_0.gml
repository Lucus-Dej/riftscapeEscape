event_inherited();
if (brainDead) {
    exit;
}

var playerDir = point_direction(x, y, oTruePlayer.x, oTruePlayer.y); 
image_angle = playerDir+90;
var mouseDist = 999;
var firstPCheck = false;

if (place_meeting(x, y, oLineCameraCheck)) {
	enemSpeed = initalSpeed;
	
	image_index = 1;
	if (tempAlpha < 1) {
		tempAlpha += 0.025;
	}
} else {
	enemSpeed = 0.05;
	if (tempAlpha > 0.2) {
		tempAlpha -= 0.05;
	}
	image_index = 0;
}
if (!halfRaged && !fullRaged && rageTimer > rageBreak*0.5) {
	halfRaged = true;
	image_index = 1;
}

// countdown
if (shoot_cooldown > 0 && canSeePlayer) {
    shoot_cooldown--;
}

// fire when ready
if (shoot_cooldown <= 0 && canSeePlayer) {
	var dist = point_distance(x, y, oTruePlayer.x, oTruePlayer.y);
	var tth = dist/bullet_speed;
	var futureX = oTruePlayer.x + oTruePlayer.hsp*tth*0.8;
	var futureY = oTruePlayer.y + oTruePlayer.vsp*tth*0.8;
	var dir = point_direction(x, y,futureX, futureY);
	var bullet = bulletFire(x, y, dir, bullet_speed, damage, oBadBullet, id);
	bullet.sprite_index = sIcyBullet;
	bullet.dotDamage = 1;
	bullet.dotTarget = oTruePlayer;
	bullet.dotTicks = 12;
	bullet.dotDelay = 20;
	type = dotType.ice;

    shoot_cooldown = shoot_delay;
}
image_alpha = tempAlpha;