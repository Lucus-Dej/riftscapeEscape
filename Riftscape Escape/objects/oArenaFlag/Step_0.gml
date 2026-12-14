if (manager == noone) {
	with (oWavebasedManager) {
		if (RoomID == other.RoomID) {
			other.manager = id;
		}
	}
}
if (instance_exists(manager) && manager.state = waveState.done && !finished) {
	displayDuration = 240;
	txt = "Bravo, Vessel, bravo... Claim your reward.";
	finished = true;
	var newItem = rollItem(true, itemSearchType.simple);
	spawnItem(newItem,id, RoomID);
}
if (instance_exists(oTruePlayer) && distance_to_object(oTruePlayer) < 320 && !gaveHint) {
	gaveHint = true;
}
if (displayDuration > 0) {
	displayDuration--;
	displayText(txt, true);
}