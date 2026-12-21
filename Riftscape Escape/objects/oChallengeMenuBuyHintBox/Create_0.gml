click = function () {
	if (dustType == dustBuyType.upgrades) {
		global.lifestats.dust -= 12;
		variable_struct_set(global.lifestats.hintsBought, key, true);
		instance_destroy()
	} else {
		global.lifestats.dust --;
		var currentRoom = oSettingManager.roomMenu.roomData[$ buyID];
		var roomName = string(buyID);
		switch (buyID) {
			case "rune":
			global.lifestats.runeProgressed += 0.3;
			currentRoom.amount = global.lifestats.runeProgressed;
			checkRoomLevelProg(roomName);
			currentRoom.tier = global.meta.roomLvl.rune
			break;
			
			case "shop":
			global.lifestats.shopProgressed += 1.25;
			currentRoom.amount = global.lifestats.shopProgressed;
			checkRoomLevelProg(roomName);
			currentRoom.tier = global.meta.roomLvl.shop
			break;
			
			case "arena":
			global.lifestats.arenaProgressed += 0.16;
			currentRoom.amount = global.lifestats.arenaProgressed;
			currentRoom.tier = global.meta.roomLvl.arena
			checkRoomLevelProg(roomName);
			break;
			
			case "ritual":
			global.lifestats.ritualProgressed += 0.5;
			currentRoom.amount = global.lifestats.ritualProgressed;
			currentRoom.tier = global.meta.roomLvl.ritual
			checkRoomLevelProg(roomName);
			break;
			
			case "pure":
			global.lifestats.purificationProgressed += 0.12;
			currentRoom.amount = global.lifestats.purificationProgressed;
			currentRoom.tier = global.meta.roomLvl.pure
			checkRoomLevelProg(roomName);
			break;
			
			case "slots":
			global.lifestats.slotsProgressed += 0.5;
			currentRoom.amount = global.lifestats.slotsProgressed;
			currentRoom.tier = global.meta.roomLvl.slots
			checkRoomLevelProg(roomName);
			break;
		}
		
	}
	
}
if (global.lifestats.dust > 8) {
	canBeBought = true;
} else {
	canBeBought = false;
}
tempAlpha = 1;
//image_xscale = 11;
//image_yscale = 1.5;
faded = false;
display = true;
baseY = y;
txt = "Buy Hint For: 8 DUST";
dustType = dustBuyType.upgrades;
buyID = "";