event_inherited();
if (!active) exit;
var dir = point_direction(x, y, target.x, target.y);
image_angle = dir-90;
if (cooldown > 0) {
	cooldown--;
	if (cooldown == 12) {
		flash = 1;
	}
	if (oPlayerManager.hasTrapRune) {
		cooldown--;
	}
} else {
	if (instance_exists(target) && canSeePlayer) {
		var f = bulletFire(x, y, dir+40, 8, 25, oBadBullet, id);
		f.isGhost = true;
		f.image_alpha = 0.8;
		var t = bulletFire(x, y, dir-40, 8, 25, oBadBullet, id);
		t.isGhost = true;
		t.image_alpha = 0.8;
		cooldown = delay;
	}
	
}