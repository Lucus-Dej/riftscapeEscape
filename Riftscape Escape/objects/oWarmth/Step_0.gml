event_inherited();
if (brainDead) {
    exit;
}
if (array_length(warmthTargetArray) > 0) {
	image_alpha = 0.85;
	invincible = true;
} else {
	image_alpha = 1;
	invincible = false;
}
if (warmthPower < warmthPowerCap) {
	warmthPower += 0.2;
}
if (instance_exists(oTruePlayer) && !global.playerInvis) {
	var targetDist = point_distance(x, y, oTruePlayer.x, oTruePlayer.y);
	var ang = point_direction(x, y, oTruePlayer.x, oTruePlayer.y)
	image_angle = ang-90;
}

if (shoot_cooldown > 0) {
	shoot_cooldown--;
} else {
	with (oEnemy) {
		if (object_index != other.object_index && !sub ) {
			var warmthDist = point_distance(x, y, other.x, other.y);
			if (warmthDist <= other.warmthDistCheck) {
				var i = array_get_index(other.warmthTargetArray, id);
				if (i == -1) {
					array_push(other.warmthTargetArray, id);
				}
			}
		}
	}
	if (array_length(warmthTargetArray) > 0) {
		
		// purify array for valid targets
		for (var i = array_length(warmthTargetArray); i > 0; i--) {
			var enem = warmthTargetArray[i-1];
			if (instance_exists(enem)) {
				var checkDist = point_distance(x, y, enem.x, enem.y);
				if (checkDist > warmthDistCheck) {
					array_delete(warmthTargetArray, i, 1);
				}
				
			} else {
				array_delete(warmthTargetArray, i, 1);
			}
		}
		
		// actual attack logic (finally)
		
		var currentPower = warmthPower;
		var penalty = 0;
		for (var i = array_length(warmthTargetArray); i > 0; i--) {
			var enem = warmthTargetArray[i-1];
			if (instance_exists(enem))
			if (enem.enemyHP < enem.healthTotal && currentPower > 0) {
				if (enem.isBoss) {
					enem.enemyHP += 6;
					penalty += 8;
					currentPower -= 8;
				} else {
					enem.enemyHP += 1;
					penalty += 2;
					currentPower -= 2;
				}
				if (enem.enemyHP > enem.healthTotal) {
					enem.enemyHP = enem.healthTotal
				}
			}
		}
		
		warmthPower -= penalty;
		shoot_cooldown = shoot_delay;
	}
}


