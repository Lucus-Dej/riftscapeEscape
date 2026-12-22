oPlayerManager.runeTxt = desc;
oPlayerManager.displayRuneDuration = 60;

if (keyboard_check_pressed(vk_space) && object_index != oDullRune) {
	if (instance_exists(oRuneRoomFlag)) {
		endOfCombatCheck()
		with (oRoomManager) {
			if (RoomID == other.RoomID) {
				revealFlag = true;
				discovered = true;
				unpowerDoor(RoomID, true)
				//hinted = true;
			}
		}
		powerTorzol();
		with (oGhostBarrier) {
			if (RoomID == other.RoomID) {
				revealNearbyRooms(id);
			}
		}
	}
	grabbed = true;
	array_push(oPlayerManager.activeRuneArray, object_index);
	//array_delete(oPlayerManager.validRuneArray, host.runeIndex, 1);
	global.lifestats.dust += 3;
	enableRune(object_index);
	if (global.meta.roomLvl.rune > 0) {
		oPlayerManager.xpMult += 0.05;
	}
	with (oRuneSpawner) {
		if (instance_exists(rune) && realRune && id != other.host) {
			//array_push(oPlayerManager.validRuneArray, rune.object_index);
		}
	}
	with (oRune) {
		runeLives--;
		if (runeLives <= 0) {
			instance_destroy();
		}
	}
	instance_destroy();
	with (instance_nearest(x, y, oItemFlag)) {
		var newItem = rollItem(false, itemSearchType.rune);
		var itm = spawnItem(newItem, id, -1);
		itm.runeSourced = true;
	}
}