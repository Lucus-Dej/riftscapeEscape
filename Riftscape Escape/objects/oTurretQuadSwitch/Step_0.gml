event_inherited();
if (!active) exit;
if (cooldown > 0) {
	cooldown--;
	if (cooldown == 12) {
		flash = 1;
	}
	if (oPlayerManager.hasTrapRune) {
		cooldown--;
	}
} else {
		for (var i = 0; i < 4; i++) {
			var dir2 = dir + 90*i+image_angle;
			if (i == 0) {
				bulletFire(x, y, dir2, 8, 15, oBadBullet, id);
			} else {
				bulletFire(x, y, dir2, 8, 15, oBadBullet, id, true);
			}
			
		}
		dir += 45;
		cooldown = delay;
	
}
