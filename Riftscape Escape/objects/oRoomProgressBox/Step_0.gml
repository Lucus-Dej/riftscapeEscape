if (doDraw != noone) {
	var currentRoom = oSettingManager.roomMenu.roomData[$ draw.key];
	var roomName = string(draw.key);
	draw.progress = currentRoom.amount;
	var currency = currentRoom.howTo + string(currentRoom.amount);
	var tier = currentRoom.tier;
	draw.tier = "Tier: "+string(tier);
	draw.currency = currency;
	draw.descs = currentRoom.descs
	draw.tierNum = tier;
	if (tier == 3) {
		draw.tillNextLevel = "Maximum Tier Aquired";
		draw.percent = 100;
	} else {
		var neededToNextTier = currentRoom.threshHolds[tier]-currentRoom.amount;
		draw.tillNextLevel = string(neededToNextTier) + " Until Next Tier";
	}
	if (currentRoom.tier < 3) {
		draw.percent = (currentRoom.amount/currentRoom.threshHolds[currentRoom.tier])*100
	} else {
		draw.percent = 100;
	}
	
	//show_debug_message(draw.key)
}