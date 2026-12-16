if (instance_exists(oTruePlayer) && !instance_exists(oEnemy)) {
	if (maxAlpha < 1) {
		maxAlpha += 0.02;
	}
	var dist = point_distance(x, y, oTruePlayer.x, oTruePlayer.y);
	var distAlpha = 1 - dist/maxDist;
	
	image_alpha = min(maxAlpha, distAlpha)
	if (dist < 64 && keyboard_check_pressed(vk_space)) {
		// logic here
		if (index < array_length(dialArray)) {
			runDial(index);
		}
		if (index >= array_length(dialArray)) {
			newToSay = false;
			if (canEndRoom && !endedRoom) {
				with (oRoomManager) {
					if (RoomID == other.RoomID) {
						revealFlag = true;
						discovered = true;
						unpowerDoor(RoomID, true)
						//hinted = true;
					}
				}
			}
			
		}
	} 
} else {
	if (maxAlpha > 0) {
		maxAlpha -= 0.02;
	}
	image_alpha = maxAlpha
}
