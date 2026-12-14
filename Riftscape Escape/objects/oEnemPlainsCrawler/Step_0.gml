event_inherited();
if (brainDead) {
    exit;
}
if (warRuneList != -1) {
	if (ds_list_size(warRuneList) > 0) {
		enemSpeed = initalSpeed*0.1;
	} else {
		enemSpeed = initalSpeed;
	}
}
if (linkTimer > 0) {
	linkTimer--;
} else {
	linkTimer = linkCooldown;
	ds_list_clear(warRuneList);
	collision_circle_list(x, y, 256, oEnemy, false, true, warRuneList, true);
	for (var i = 0; i < ds_list_size(warRuneList); i++) {
		var b = warRuneList[| i];
		if (b.sub) {
			continue;
		}
		var makeLink = true;
		var len = array_length(links);
		for (var j = 0; j < len; j++) {
			var l = links[j];
			
			if (!instance_exists(l)) {
				continue;
			}
			
			if (l.host == b || l.connector == b) {
				makeLink = false;
				break;
			}
		}
		
		if (array_length(links) > maxLinks) {
			makeLink = false;
		}
		if (makeLink) {
			//other.connected = true;
			var link = instance_create_layer(x, y, "Instances", oPlainsEnemConnector);
			array_push(links, link)
			array_push(b.links, link)
			link.host = id;
			link.connector = b;
		}
	}
}


// countdown
if (shoot_cooldown > 0 && canSeePlayer) {
    shoot_cooldown--;
}


// fire when ready
if (shoot_cooldown <= 0) {
	var dist = point_distance(x, y, oTruePlayer.x, oTruePlayer.y);
	var tth = dist/bullet_speed;
	var futureX = oTruePlayer.x + oTruePlayer.hsp*tth*0.8;
	var futureY = oTruePlayer.y + oTruePlayer.vsp*tth*0.8;
	var dir = point_direction(x, y,futureX, futureY);
	//image_alpha = dir+90;
	var bullet = bulletFire(x, y, dir, bullet_speed, damage, oPoisonBullet, id);
    shoot_cooldown = shoot_delay;
}

var l = irandom(shoot_delay*0.25)
if (l == 1) {
	var sand = instance_create_layer(x, y, "Instances", oPlainsCrawlerSlime);
	sand.image_xscale = 1;
	sand.image_yscale = 1;
	if (isBoss) {
		sand.existance *= hpMult*1.1;
	}
}