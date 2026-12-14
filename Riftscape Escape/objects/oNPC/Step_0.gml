if (instance_exists(oTruePlayer) && !instance_exists(oEnemy)) {
	if (image_alpha < 1) {
		image_alpha += 0.02;
	}
	var dist = point_distance(x, y, oTruePlayer.x, oTruePlayer.y);
	
	if (dist < 64 && keyboard_check_pressed(vk_space)) {
		// logic here
		if (index < array_length(dialArray)) {
			runDial(index);
		}
		if (index >= array_length(dialArray)) {
			newToSay = false;
		}
	}
} else {
	if (image_alpha > 0) {
		image_alpha -= 0.02;
	}
}
