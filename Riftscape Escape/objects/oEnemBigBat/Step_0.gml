event_inherited();
if (brainDead) {
    exit;
}
/*
if (!canSeePlayer || point_distance(x, y, oTruePlayer.x, oTruePlayer.y) > 256) {
	enemSpeed = initalSpeed*4.2;
} else if (canSeePlayer) {
	enemSpeed = initalSpeed;
} */
// countdown
var targetDist = point_distance(x, y, oTruePlayer.x, oTruePlayer.y);
if (!isDashing && shoot_cooldown > 0) {
	shoot_cooldown--;
}
if (isDashing) {
	if (dashTimer > 0) {
		dashTimer--;
		x += lengthdir_x(dashSpeed, dashDir);
		y += lengthdir_y(dashSpeed, dashDir);
	} else {
		isDashing = false;
		shoot_cooldown = irandom_range(shoot_delay*0.5, shoot_delay*2);
		path_end();
		path_timer = 0;
	}
}

x += irandom_range(-2, 2);
y += irandom_range(-2, 2);
// fire when ready
if (shoot_cooldown <= 0) {
	var dist = point_distance(x, y, oTruePlayer.x, oTruePlayer.y);
	var ranNum = irandom_range(1, 3);
	if (ranNum == 1 && dist < 512) {
		var tth = dist/bullet_speed;
		var futureX = oTruePlayer.x + oTruePlayer.hsp*tth*0.8;
		var futureY = oTruePlayer.y + oTruePlayer.vsp*tth*0.8;
		var dir = point_direction(x, y,futureX, futureY);
		var bullet = bulletFire(x, y, dir, bullet_speed, damage, oBadBullet, id);
		bullet.image_xscale += 0.5;
		bullet.image_yscale += 0.5;
		bullet.isGhost = true;
		with (bullet) {
			if (layer_get_name(layer) != "Flying") {
				layer = layer_get_id("Flying");
			}
		}
		
	    shoot_cooldown = shoot_delay;
	} else {
		isDashing = true;
		path_end();
		path_timer = 999;
		shoot_cooldown = 999;
		//pathfind(global.flyGrid, oTruePlayer, enemSpeed*5, id);
		dashDir = point_direction(x, y, oTruePlayer.x, oTruePlayer.y);
		dashTimer = dashDuration;
	}
}
