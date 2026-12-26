if (oPlayerManager.hasCrystalThought) {
	pathTimer--;
	target = instance_nearest(x, y, oEnemy);
	if (!instance_exists(target)) {
		exit;
	}
	if (pathTimer <= 0) {
		
		pathTimer = 10;
		if (instance_exists(target)) {
			pathfind(global.Grid, target, chaseSpeed, id);
			
		}
	}
}