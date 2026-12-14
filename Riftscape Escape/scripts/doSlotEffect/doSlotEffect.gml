function doSlotEffect(_caller){
	var reallyGoodArray = ["newItem", "lotsPowerup", "shatterRune", "maxHealthFull"];
	var goodArray = ["specialRoomUp", "ranStatUp", "freePage", "freePowerupsSmall", "freeReroll", "grantReroll"];
	var neutralArray = ["dust", "itemForPowerups", "powerupsForItems", "freeCharge", "maxHealthUp"]
	var badArray = ["ranStatDown", "xpDown", "dmgLmao"];
	var reallyBadArray = ["loseItem", "rune"];
	
	var reallyGoodCount = 100;
	var goodCount = 95;
	var neutralCount = 80;
	var badCount = 20;
	var reallyBadCount = 6;
	var rarity = slotRarity.neutral;
	
	var rarityArray = ["test"];

	var e = irandom_range(1, 100);
	if (oItemManager.hasGoldCoin) {
		e += 5;
	}
	if (global.meta.roomLvl.slots >= 3) {
		e += 2.5;
	}
		if (e < reallyBadCount) {
			rarity = slotRarity.reallyBad;
		} else if (e < badCount){
			rarity = slotRarity.bad;
		} else if (e < neutralCount){
			rarity = slotRarity.neutral;
		} else if (e < goodCount){
			rarity = slotRarity.good;
		} else {
			rarity = slotRarity.reallyGood;
		} 
		switch (rarity) {
			case 0: // really good
			cloneEffectArray(reallyGoodArray, rarityArray);
			break
		
			case 1: // good
			cloneEffectArray(goodArray, rarityArray);
			break
		
			case 2: // neutral
			cloneEffectArray(neutralArray, rarityArray);
			break
		
			case 3: // bad
			cloneEffectArray(badArray, rarityArray);
			break
		
			case 4:  // really bad
			cloneEffectArray(reallyBadArray, rarityArray);
			break
		}
	
	var c = irandom(array_length(rarityArray)-1);
	var effect = rarityArray[c];
	var desc = "NOTHING HAPPENS!";
	show_debug_message(effect);
	
	switch (rarity) {
		// really good
		case 0: 
		switch (effect) {
			case "newItem": 
			desc = "FREE ITEM!"
			var item = rollItem(true, itemSearchType.random);
			if (_caller.object_index == oTruePlayer) {
				instance_create_layer(_caller.x, _caller.y, "Items", item);
			} else {
				instance_create_layer(_caller.x, _caller.y+96, "Items", item);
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
				rollConsumable(_caller, irandom_range(-128, 128), irandom_range(-128, 128));
			}
			break;
		}
		
		// good
		case 1:
		switch (effect) {
			case "specialRoomUp": 
			if (instance_exists(oFloorManager)) {
				global.specialRoomBonus.allRooms += 3;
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
				if (_caller.object_index == oTruePlayer) {
					instance_create_layer(_caller.x, _caller.y, "Items", page);
				} else {
					instance_create_layer(_caller.x, _caller.y+96, "Items", page);
				}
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
				rollConsumable(_caller, irandom_range(-128, 128), irandom_range(-128, 128));
			}
			break;

		}
		break;
		
		// neutral
		case 2:
		switch (effect) {
			case "dust":
			with (instance_nearest(x, y, oSlotMachine)) {
				if (_caller.object_index == oTruePlayer) {
					instance_create_layer(_caller.x, _caller.y, "Items", oDust);
				} else {
					instance_create_layer(_caller.x, _caller.y+96, "Items", oDust);
				}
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
						rollConsumable(_caller, irandom_range(-128, 128), irandom_range(-128, 128));
	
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
				
				oItemManager.luckBonus -= r*0.6;
				if (_caller.object_index == oTruePlayer) {
					instance_create_layer(_caller.x, _caller.y, "Items", newItem);
				} else {
					instance_create_layer(_caller.x, _caller.y-96, "Items", newItem);
				}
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
			desc = "SMALL RECOVERY!";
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
			if (global.player_health <= 0 && !global.meta.challenges.gotItemGoldCoin) {
				global.meta.challenges.gotItemGoldCoin = true;
				showChallenge("gotItemGoldCoin")
			}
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
	oPlayerManager.runeTxt = desc;
	oPlayerManager.displayRuneDuration = 60;
	return desc;
}

function cloneEffectArray (_sourceArray, _originArray) {
	array_delete(_originArray, 0, array_length(_originArray))
	array_copy(_originArray, 0, _sourceArray, 0, array_length(_sourceArray))
}