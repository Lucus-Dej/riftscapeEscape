function doSlotEffect(_num){
	var e = irandom(array_length(rarityArray)-1);
	var effect = rarityArray[e];
	var desc = "NOTHING HAPPENS!";
	show_debug_message(effect);
	switch (_num) {
		// really good
		case 0: 
		switch (effect) {
			case "newItem": 
			desc = "FREE ITEM!"
			var item = rollItem(true, itemSearchType.random);
			with (instance_nearest(x, y, oSlotMachine)) {
				instance_create_layer(x, y+64, "Items", item);
			}
			break;
			case "maxHealthFull":
			desc = "FEEL REFRESHED";
			global.healthPenalty = 1;
			break;
			
			case "shatterRune":
			desc = "BREAK THY CHAINS";
			oPlayerManager.canDestroyRune = true;
			break;
			
			case "lotsPowerup": 
			desc = "POWERUPS FOR EVERYONE!"
			var count = irandom_range(22, 28);
			for (var i = 0; i < count; i++) {
				rollConsumable(instance_nearest(x, y, oSlotMachine), irandom_range(-128, 128), irandom_range(-128, 128));
			}
			break;
		}
		
		// good
		case 1:
		switch (effect) {
			case "specialRoomUp": 
			if (instance_exists(oFloorManager)) {
				oFloorManager.specialRoomBonus += 3;
				desc = "MORE SPECIAL ROOMS!"
			}
			
			break;
			
			case "ranStatUp": 
			desc = "RANDOM LEVEL UP!"
			var l = irandom_range(1, 6);
			switch(l) {
				case 1:
				fateUp();
				break;
			
				case 2:
				lifeUp();
				break;
			
				case 3:
				realityUp();
				break;
			
				case 4:
				thoughtUp();
				break;
			
				case 5:
				timeUp();
				break;
			
				case 6:
				essenceUp();
				break;
			
			
		}
			break;
			
			case "freePage": 
			if (instance_exists(oItemManager)) {
				var i = irandom(array_length(oItemManager.pageArray)-1);
				var page = oItemManager.pageArray[i];
				desc = "FREE PAGE!"
				instance_create_layer(x, y+64, "Items", page);
			}
		
			break;
		
			case "grantReroll":
			desc = "CHANGE YOUR FATE!"
			oItemManager.ritualRerollAvailable = true;
			break;
			
			case "freePowerupsSmall": 
			desc = "SOME POWERUPS!"
			var count = irandom_range(4, 12);
			for (var i = 0; i < count; i++) {
				rollConsumable(instance_nearest(x, y, oSlotMachine), irandom_range(-128, 128), irandom_range(-128, 128));
			}
			break;

		}
		break;
		
		// neutral
		case 2:
		switch (effect) {
			case "dust":
			with (instance_nearest(x, y, oSlotMachine)) {
				instance_create_layer(x, y+64, "Items", oDust);
			}
			desc = "DUST! WHAT DOES IT DO?"
			break;
			
			case "itemForPowerups": 
			if (instance_exists(oItemManager)) {
				if (array_length(oItemManager.itemList) > 0) {
					desc = "POWERUPS... AT A COST!"
					var i = irandom(array_length(oItemManager.itemList)-1);
					var item = oItemManager.itemList[i];
					var r = findItemRarity(item)
					itemRemove(item, true);
				
					var count = irandom_range(r*4+6, r*8+8);
					for (var f = 0; f < count; f++) {
						rollConsumable(instance_nearest(x, y, oSlotMachine), irandom_range(-128, 128), irandom_range(-128, 128));
	
					}
				}
			
			}
			break;
		
			case "powerupsForItems": 
			if (instance_exists(oItemManager)) {
				desc = "ITEM... AT A COST!";
				var newItem = rollItem(true, itemSearchType.random, true);
				var r = findItemRarity(newItem)
				if (oPlayerManager.xpMult > r*0.04) {
					oPlayerManager.xpMult -= r*0.04;
				}
				
				oItemManager.luckBonus -= r*0.75;
				instance_create_layer(x, y-64, "Items", newItem)
			}
			break;
		
			case "freeCharge": 
			global.itemCharges++;
			desc = "CHARGE UP!"
			break;
			
			case "maxHealthUp":
			global.healthPenalty += 0.15;
			if (global.healthPenalty > 1) {
				global.healthPenalty = 1;
			}
			break;
		}
		break;
		
		// bad
		case 3:
		switch(effect) {
			case "ranStatDown": 
			desc = "RANDOM LEVEL DOWN!"
			var l = irandom_range(1, 6);
			switch(l) {
				case 1:
				fateDown();
				break;
			
				case 2:
				lifeDown();
				break;
			
				case 3:
				realityDown();
				break;
			
				case 4:
				thoughtDown();
				break;
			
				case 5:
				timeDown();
				break;
			
				case 6:
				essenceDown();
				break;
			}
			break;
			
			case "xpDown":
			
			if (oPlayerManager.xpTotal != 0) {
				oPlayerManager.xpTotal /= 2;
				desc = "XP DOWN!"
			}
			break;
			
			case "dmgLmao":
			desc = "THAT'S GOTTA HURT!"
			playerTakeDamage(35, damageType.basic, id, true);
			break;
		}
		break;
		
		// very bad
		case 4:
		switch(effect) {
			case "loseItem":
			if (instance_exists(oItemManager)) {
				if (array_length(oItemManager.itemList) > 1) {
					desc = "NO ITEM FOR YOU!"
					var i = irandom(array_length(oItemManager.itemList)-1);
					var item = oItemManager.itemList[i];
					var r = findItemRarity(item)
					itemRemove(item, true);
				}
			
			}
			break;
			
			case "rune":
			if (array_length(oPlayerManager.validRuneArray) > 0) {
				desc = "FREE RUNE!"
				var r = irandom(array_length(oPlayerManager.validRuneArray)-1);
				var rune = oPlayerManager.validRuneArray[r];
				array_delete(oPlayerManager.validRuneArray, r, 1);
				array_push(oPlayerManager.activeRuneArray, rune);
				enableRune(rune);
			}
			break;
		}
		break;
	}
	
	return desc;
}