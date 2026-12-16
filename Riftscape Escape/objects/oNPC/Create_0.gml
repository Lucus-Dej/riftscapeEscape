enum npcList {
	krostNPC,
	sifterNPC,
	alextraNPC,
	veriNPC,
	virstNPC,
	torzNPC,
	connor,
	keys,
	
	blank,
}
canEndRoom = false;
endedRoom = false;
maxAlpha = 1;
isLightExcluded = false;
identity = npcList.blank;
index = 0;
maxDist = 256;
dialArray = [];
newToSay = true;
sprs = {
	idle: sBars,
	talking: sBars,
}
image_xscale = 2;
image_yscale = 2;


runDial = function (_index) {
	if (_index < array_length(dialArray)) {
		var txt = dialArray[_index];
		index++;
		oPlayerManager.runeTxt = txt;
		oPlayerManager.displayRuneDuration = 240;
	} else if (canEndRoom && !endedRoom) {
		endedRoom = true;
		if (RoomID != -1) {
			with (oRoomManager) {
				if (RoomID == other.RoomID) {
					revealNearbyRooms(id)
					revealFlag = true;
					discovered = true;
					//hinted = true;
				}
			}
		}
	}
	
}