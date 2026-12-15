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
	if (global.meta.roomLvl.arena > 2) {
		var newItem = rollItem(true, itemSearchType.boss);
		var itm = spawnItem(newItem,id, RoomID,,true,128);
		var newItemer = rollItem(true, itemSearchType.boss);
		
		var itm1 = spawnItem(newItemer,id, RoomID,,true,-128);
	
	} else {
		var newItem = rollItem(true, itemSearchType.simple);
		spawnItem(newItem,id, RoomID);
	}
	
}
if (instance_exists(oTruePlayer) && distance_to_object(oTruePlayer) < 320 && !gaveHint) {
	gaveHint = true;
}
if (displayDuration > 0) {
	displayDuration--;
	displayText(txt, true);
}