if (oItemManager.hasFireCharm) {
	var i = irandom_range(1, 40) + global.playerTime*0.6;
	if (i >= 40) {
		var fCount = 6;
		var spacing = 8;
		var startingAng = irandom_range(1, 360) - (spacing*fCount)/2;
		for (var f = 0; f < fCount; f++) {
			var ranSpeed = global.bullet_speed * (random_range(0.5, 1.5));
			fireFireFireCharm(x, y, startingAng, ranSpeed);
			startingAng += spacing;
		}
	}
}
if (oItemManager.hasLightningCharm) {
	var i = irandom_range(1, 40) + global.playerTime*0.6;
	if (i >= 40) {
		chainLightningAt(damage*0.1, id, , false)
	}
}
if (oPlayerManager.hasCrystalThought) {
	target = instance_nearest(x, y, oEnemy);
	pathTimer--;
	if (target != noone && instance_exists(target) && pathTimer <= 0) {
		pathfind(global.Grid, target, chaseSpeed, id);
		pathTimer = 10;
	}
}