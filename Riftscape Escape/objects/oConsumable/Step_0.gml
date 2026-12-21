if (idleTime > 0) {
	idleTime--;
}
//existenceTime--;
image_alpha = (existenceTime/maxExistTime);
if (existenceTime <= 0) {
	instance_destroy();
}
if (displayDesc) {
	displayItemFunction(object_index);
}
if (instance_exists(oTruePlayer)) {
	var dist = point_distance(x, y, oTruePlayer.x, oTruePlayer.y);
	var range = 128;
	if (oItemManager.hasBrokenMagnet) {
		range*= 2;
	}
	if (dist < range) {
		x = lerp(x, oTruePlayer.x, 0.01)
		y = lerp(y, oTruePlayer.y, 0.01)
	}
}