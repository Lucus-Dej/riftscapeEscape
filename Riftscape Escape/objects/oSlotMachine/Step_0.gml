if (collisionTimer > 0) {
	collisionTimer--;
	displayDuration = collisionTimer;
	
	displayText(txt, true);
}
if (instance_exists(oTruePlayer)) {
	var dist = point_distance(x, y, oTruePlayer.x, oTruePlayer.y);
	
	if (dist < 96 && keyboard_check_pressed(vk_space) && !exploded && collisionTimer <= 0) {
		if (global.healthPenalty > 0.1) {
			global.healthPenalty -= 0.025;
		} else if (!global.meta.challenges.gotItemSacDagger) {
			global.meta.challenges.gotItemSacDagger = true;
			showChallenge("gotItemSacDagger")
		}
		var i = irandom_range(1, 100);
		if (i < reallyBadCount) {
			rarity = slotRarity.reallyBad;
		} else if (i < badCount){
			rarity = slotRarity.bad;
		} else if (i < neutralCount){
			rarity = slotRarity.neutral;
		} else if (i < goodCount){
			rarity = slotRarity.good;
		} else {
			rarity = slotRarity.reallyGood;
		} 
		switch (rarity) {
			case 0: // really good
			cloneEffectArray(reallyGoodArray);
			break
		
			case 1: // good
			cloneEffectArray(goodArray);
			break
		
			case 2: // neutral
			cloneEffectArray(neutralArray);
			break
		
			case 3: // bad
			cloneEffectArray(badArray);
			break
		
			case 4:  // really bad
			cloneEffectArray(reallyBadArray);
			break
		
		
		}
	
		txt = doSlotEffect(rarity);
		oPlayerManager.runeTxt = txt;
		oPlayerManager.displayRuneDuration = 60;
		collisionTimer = collisionCooldown;
		var t = irandom_range(1, 100);
		if (failChance > t) {
			exploded = true;
			sprite_index = sSlotMachineExploded;
			i = irandom_range(1, 100);
			if (i < reallyBadCount) {
				rarity = slotRarity.reallyBad;
			} else if (i < badCount){
				rarity = slotRarity.bad;
			} else if (i < neutralCount){
				rarity = slotRarity.neutral;
			} else if (i < goodCount){
				rarity = slotRarity.good;
			} else {
				rarity = slotRarity.reallyGood;
			} 
			switch (rarity) {
				case 0: // really good
				cloneEffectArray(reallyGoodArray);
				break
		
				case 1: // good
				cloneEffectArray(goodArray);
				break
		
				case 2: // neutral
				cloneEffectArray(neutralArray);
				break
		
				case 3: // bad
				cloneEffectArray(badArray);
				break
		
				case 4:  // really bad
				cloneEffectArray(reallyBadArray);
				break
			}
			txt = doSlotEffect(rarity);
		} else {
			failChance += 2.5;
		}
	}
}
