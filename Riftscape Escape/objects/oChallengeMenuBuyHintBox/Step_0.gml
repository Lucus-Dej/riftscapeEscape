if (dustType == dustBuyType.upgrades) {
	if (global.lifestats.dust > 8) {
		if (instance_exists(oSettingManager.challengeMenu.activeBox)) {
			var currentIndex = oSettingManager.challengeMenu.activeBox.buttonID;
			key = oSettingManager.challengeMenu.challengeKeys[currentIndex];
			
		}
		
		canBeBought = true;
		txt = "Buy Hint For: 12 DUST";
	} else {
		canBeBought = false;
		tempAlpha = 0.2;
		txt = "Not Enough Dust For Hint";
	}
} else {
	if (!oSettingManager.drawRoomProgress) {
		instance_destroy()
	}
	if (global.lifestats.dust > 0) {
		canBeBought = true;
		txt = "Contribute Dust To Room Progress";
	} else {
		canBeBought = false;
		tempAlpha = 0.2;
		txt = "Not Enough Dust";
	}
}

if (global.do3d && display) {
	var mx = device_mouse_x_to_gui(0);
	var my = device_mouse_y_to_gui(0);
	var hovering = point_in_rectangle(mx, my, x - sprite_width * 0.5, y - sprite_height * 0.5, x + sprite_width * 0.5, y + sprite_height  * 0.5)
	
	if (hovering && global.inCombat) {
		faded = true;
		image_alpha = 0.3;
	} else if (hovering) {
		image_alpha = 0.5;
		faded = true;
	} else if (!hovering) {
		image_alpha = 1;
	}
	if (hovering && mouse_check_button_pressed(mb_left)) {
	    click();
	}
}

