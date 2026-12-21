if (array_length(damageArray) > 0) {
	for (var i = array_length(damageArray) - 1; i >= 0; i--) {
		if (damageTimerArray[i] < dmgRefreshTime) {
			damageTimerArray[i]++;
		} else {
			array_delete(damageTimerArray, i, 1);
			array_delete(damageArray, i, 1);
		}
	}
}

if (mode == SWORDMODE.attacking) {
	// chase to where the oMouseTracker object was at the beginning of the mode switch. once they get within 8 or so pixels, they return back
	accelSpeed += 0.005;
	if (buffer < 6) {
		buffer++;
		if (buffer >= 6) {
			validForTp = true;
		}
	}
	
	var dir = point_direction(x, y, xTo, yTo);
	direction  -= clamp(angle_difference(direction, dir), -rot, rot)
	
	x += lengthdir_x(chaseSpeed, direction);
	y += lengthdir_y(chaseSpeed, direction);
	
	var dist = point_distance(x, y, xTo, yTo)
	if (dist <= 48 ) { //&& attackTimer >= attackDuration) {
		attackTimer = 0;
		mode = SWORDMODE.controlling;
		follow = oMouseTracker;
	}
} else if (mode == SWORDMODE.controlling) {
	if (attackTimer < attackDuration) {
		attackTimer++;
	} else {
		mode = SWORDMODE.returning;
	}
	if (oPlayerManager.swordAttPressed && validForTp) {
		oTruePlayer.x = x;
		oTruePlayer.y = y;
		instance_destroy();
	}
} else if (mode == SWORDMODE.returning) {
	follow = oTruePlayer;
	accelSpeed += 0.02;
	var dist = point_distance(x, y, follow.x, follow.y)
	if (dist <= 48 ) { //&& attackTimer >= attackDuration) {
		instance_destroy()
	}
}
if (instance_exists(follow)) {
	accelSpeed += 0.015;
	xTo = follow.x;
	yTo = follow.y;
	var dir = point_direction(x, y, follow.x, follow.y);
	direction  -= clamp(angle_difference(direction, dir), -rot, rot)
	
	x += lengthdir_x(chaseSpeed, direction);
	y += lengthdir_y(chaseSpeed, direction);
	
}
ang += rot;
if (validForTp) {
	flash += flashRate;
	if (flash >= 1 || flash <= -1) {
		flashRate *= -1;
	}
} else {
	flash = 0;
}
if (oItemManager.hasIceCharm) {
	var i = irandom_range(1, 120) + global.playerTime*0.6;
	if (i >= 60) {
		var snow = instance_create_layer(x, y, "Instances", oSnowStorm);
		snow.speed = global.bullet_speed*0.4;
		snow.direction = ang;
	}
}
if (oItemManager.hasFireCharm) {
	var i = irandom_range(1, 60) + global.playerTime*0.6;
	if (i >= 60) {
		var fCount = 6;
		var spacing = 8;
		var startingAng = ang - (spacing*fCount)/2;
		for (var f = 0; f < fCount; f++) {
			var ranSpeed = global.bullet_speed * (random_range(0.5, 1.5));
			fireFireFireCharm(x, y, startingAng, ranSpeed);
			startingAng += spacing;
		}
	}
}
if (oItemManager.hasLightningCharm) {
	var i = irandom_range(1, 60) + global.playerTime*0.6;
	if (i >= 60) {
		chainLightningAt(damage*0.3, id, , false)
	}
}
if (oItemManager.hasBloodCharm) {
	var spill = instance_create_layer(x, y, "Items", oBloodSpill)
	spill.dmg = damage;
	var scale = random_range(0.5, 0.75);
	scale = (image_xscale*0.5)*scale;
	spill.image_xscale = scale;
	spill.image_yscale = scale;
}