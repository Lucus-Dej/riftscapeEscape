if (manager == noone) {
	with (oRoomManager) {
		if (RoomID == other.RoomID) {
			other.manager = id;
		}
	}
}
if (array_length(spawnArray) >= 6 && !instance_exists(oEnemy) && !finished) {
	oItemManager.ritualRerollAvailable = true;
	displayDuration = 240;
	disText = "Wonderful. Interact with a talisman to channel my boon.";
	consumableAdd(oDust)
	finished = true;
	with (oRoomManager) {
		if (RoomID == other.RoomID) {
			revealFlag = true;
			discovered = true;
			unpowerDoor(RoomID, true)
			//hinted = true;
		}
	}
	endOfCombatCheck()
	powerTorzol();
	with (oGhostBarrier) {
		if (RoomID == other.RoomID) {
			revealNearbyRooms(id);
		}
	}
}
if (instance_exists(oTruePlayer) && distance_to_object(oTruePlayer) < 320 && !gaveHint) {
	gaveHint = true;
	with (manager) {
		event_user(2);
	}
}
if (displayDuration > 0) {
	displayDuration--;
	displayText(disText, true);
}