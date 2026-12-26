event_inherited();
if (brainDead) {
    exit;
}


if (instance_exists(oTruePlayer) && !global.playerInvis) {
	var targetDist = point_distance(x, y, oTruePlayer.x, oTruePlayer.y);
	dashDir = point_direction(x, y, oTruePlayer.x, oTruePlayer.y)
	image_angle = dashDir-90;
}
if (place_meeting(x, y, oLineCameraCheck)) {
	image_alpha = 1;
} else {
	image_alpha -= 0.04;
}
if (windUpTimer > 0) {
	windUpTimer--;
} else {
	isDashing = true;
	path_timer = 999;
	path_end();
}
if (isDashing) {
	dashSpeed += 0.08;
	x += lengthdir_x(dashSpeed, dashDir);
	y += lengthdir_y(dashSpeed, dashDir);
}


