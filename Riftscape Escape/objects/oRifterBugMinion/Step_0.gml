
path_timer--;
if (path_timer <= 0) {
	pathTarget = noone;
	var playerDist = -1;
	if (instance_exists(oTruePlayer)) {
		playerDist = point_distance(x, y, oTruePlayer.x, oTruePlayer.y)
	}
	if (!instance_exists(oRiftBloodSplatter)) {
		pathTarget = oTruePlayer;
	} else if (instance_exists(oRiftBloodSplatter)) {
		pathTarget = instance_nearest(x, y, oRiftBloodSplatter);
	}
	if (instance_exists(pathTarget)) {
		image_angle = point_direction(x, y, pathTarget.x, pathTarget.y)-90;
		var search = pathfind(global.Grid, pathTarget, minionSpeed, id);
		if (!search) {
			x = oTruePlayer.x;
			y = oTruePlayer.y;
		}
	}
    path_timer = path_cooldown;
}


if (array_length(bloodArray) > 0) {
	for (var i = array_length(bloodArray) - 1; i >= 0; i--) {
		if (timeArray[i] < resestTime) {
			timeArray[i]++;
		} else {
			array_delete(timeArray, i, 1);
			array_delete(bloodArray, i, 1);
		}
	}
}