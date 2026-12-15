if (instance_exists(oTruePlayer) && !instance_exists(oEnemy)) {
	if (image_alpha < 1) {
		image_alpha += 0.02;
	}
	var dist = point_distance(x, y, oTruePlayer.x, oTruePlayer.y);
	
	if (dist < 24) {
		oPlayerManager.runeTxt = "Hold Alt To Tip: "+string(typeString);
		oPlayerManager.displayRuneDuration = 120;
		//show_debug_message(string(currency)+string(tipJarType.items));
		if (currency == tipJarType.items) {
			if (keyboard_check_pressed(vk_alt)) {
				var l = irandom(array_length(oItemManager.itemList));
				if (l > 0) {
					var itm = oItemManager.itemList[l-1];
					itemRemove(itm);
					global.lifestats.ritualProgressed++;
					checkRoomLevelProg("ritual");
				}
			}
		} else {
			if (keyboard_check(vk_alt)) {
				// logic here
				switch (currency) {
			
				case tipJarType.itemLuck:
				if (oItemManager.luckBonus > 0) {
					oItemManager.luckBonus -= 0.01;
					global.lifestats.shopProgressed += 0.01;
					checkRoomLevelProg("shop");
				}
				break;
			
				case tipJarType.maxHP:
				if (global.healthPenalty > 0.1) {
					global.healthPenalty -= 0.005;
					global.lifestats.purificationProgressed += .005;
					checkRoomLevelProg("pure");
				}
				break;
			
				case tipJarType.xpMult:
				if (oPlayerManager.xpMult > 0.1) {
					oPlayerManager.xpMult -= 0.01;
					global.lifestats.arenaProgressed += 0.01;
					checkRoomLevelProg("arena");
				}
				break;
				}
			}
		}
		
	}
} else {
	if (image_alpha > 0) {
		image_alpha -= 0.02;
	}
}