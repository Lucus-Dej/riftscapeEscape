if (active) {
	if (place_meeting(x, y, oPlayer)) {
		if (instance_exists(orb) && keyboard_check(vk_space)) {
			instance_destroy(orb);
			powerDoor(RoomID, true);
			with (oPurificationSpikes) {
				if (RoomID == other.RoomID) {
					prepped = true;
					sprite_index = sBloodySpikes;
				}
			}
		}
	}
	var check = true;
	with (oPurificationSpikes) {
		if (RoomID == other.RoomID) {
			if (!used) {
				check = false;
			}
		}
	}
	if (check) {
		with (oRoomManager) {
			if (RoomID == other.RoomID) {
				revealFlag = true;
				discovered = true;
				unpowerDoor(RoomID, true)
				//hinted = true;
			}
		}
		oPlayerManager.canDestroyRune = true;
		other.drawDuration = 60;
		other.drawText = "The gift is yours. Use it well.";
		other.active = false;
		oItemManager.dustCount -= 12;
	}
}
