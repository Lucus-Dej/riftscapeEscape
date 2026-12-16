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
					switch (global.difficulty) {
						case 1:
						global.lifestats.ritualProgressed += 0.5;
						break;
		
						case 2:
						global.lifestats.ritualProgressed ++;
						break;
		
						case 3:
						global.lifestats.ritualProgressed += 1.5;
						break;
		
						case 4:
						global.lifestats.ritualProgressed += 2;
						break
					}
					
					checkRoomLevelProg("ritual");
				}
			}
		} else {
			if (keyboard_check(vk_alt)) {
				// logic here
				switch (currency) {
			
				case tipJarType.itemLuck:
				if (oItemManager.luckBonus > 0) {
					oItemManager.luckBonus -= 0.02;
					switch (global.difficulty) {
						case 1:
						global.lifestats.shopProgressed += 0.01;
						break;
		
						case 2:
						global.lifestats.shopProgressed += 0.02;
						break;
		
						case 3:
						global.lifestats.shopProgressed += 0.03;
						break;
		
						case 4:
						global.lifestats.shopProgressed += 0.05;
						break
					} 
					checkRoomLevelProg("shop");
				}
				break;
			
				case tipJarType.maxHP:
				if (global.healthPenalty > 0.1) {
					global.healthPenalty -= 0.005;
					switch (global.difficulty) {
						case 1:
						global.lifestats.purificationProgressed += 0.002;
						break;
		
						case 2:
						global.lifestats.purificationProgressed += 0.005;
						break;
		
						case 3:
						global.lifestats.purificationProgressed += 0.0075;
						break;
		
						case 4:
						global.lifestats.purificationProgressed += 0.01;
						break
					}
					checkRoomLevelProg("pure");
				}
				break;
			
				case tipJarType.xpMult:
				if (oPlayerManager.xpMult > 0.1) {
					oPlayerManager.xpMult -= 0.02;
					switch (global.difficulty) {
						case 1:
						global.lifestats.arenaProgressed += 0.01;
						break;
		
						case 2:
						global.lifestats.arenaProgressed += 0.02;
						break;
		
						case 3:
						global.lifestats.arenaProgressed += 0.03;
						break;
		
						case 4:
						global.lifestats.arenaProgressed += 0.05;
						break
					}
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