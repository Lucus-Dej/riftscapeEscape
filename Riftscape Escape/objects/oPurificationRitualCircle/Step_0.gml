if (!lockedIn) {
	if (place_meeting(x, y, oTruePlayer) && oPlayerManager.canDestroyRune) {
		active = true;
		sprite_index = sPurificationCircleActive;
		oPlayerManager.runeTxt = (txt+confirmTxt);
		oPlayerManager.displayRuneDuration = 120;
		if (keyboard_check_pressed(vk_space)) {
			switch (roomType) {
				case "rune":
				global.specialRoomBonus.rune += 8;
				break;
				
				case "shop":
				global.specialRoomBonus.shop += 8;
				break;
				
				case "slots":
				global.specialRoomBonus.slots += 8;
				break;
				
				case "ritual":
				global.specialRoomBonus.ritual += 8;
				break;
				
				case "arena":
				global.specialRoomBonus.arena += 8;
				break;
				
				case "pure":
				global.specialRoomBonus.pure += 8;
				break;
				
				
			}
			lockedIn = true;
			oPlayerManager.canDestroyRune = false;
		}
	} else {
		active = false;
		sprite_index = sPurificationCircleInactive;
	}
}
