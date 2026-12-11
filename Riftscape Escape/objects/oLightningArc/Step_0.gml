if (!instance_exists(host) || !instance_exists(connector) || existance <= 0) {
	instance_destroy();
} else {
	
	existance--;
	
	x = host.x;
	y = host.y;
	image_angle = point_direction(x, y, connector.x, connector.y);
	image_xscale = point_distance(x, y, connector.x, connector.y) / 32;
	if (!dealtDmg) {
		dealtDmg = true;
		enemyTakeDamage(dmg, connector, , , damageType.dotLightning);
	}
}



/*
if (hasConRift && instance_exists(oBulletLightningLink)) {
	with (oBulletLightningLink) {
		deathCheckTimer--;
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
		if (deathCheckTimer < 0) {
			if (instance_exists(host) && instance_exists(connector)) {
				x = host.x;
				y = host.y;
	
				image_angle = point_direction(x, y, connector.x, connector.y);
				image_xscale = point_distance(x, y, connector.x, connector.y) / 12;
				var dist = point_distance(host.x, host.y, connector.x, connector.y)
				if (dist > 256 && checkDist) {
					instance_destroy()
				}
				deathCheckTimer = deathCheckCooldown;
			} else {
				instance_destroy()
			}
		}
	}
}