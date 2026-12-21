if (instance_exists(oItemManager) && room != hordeSurvival && room != itemRoom && object_index != oDepictionOfSeraphim && !shopItem) {
	oItemManager.luckBonus += rarity+1;
	show_debug_message("MY RARITY IS: "+string(rarity))
	if (rarity == 0 && !global.meta.challenges.gotItemHollowedDice) {
		global.lifestats.simpleSkipped++;
		if (global.lifestats.simpleSkipped >= 30) {
			global.meta.challenges.gotItemHollowedDice = true;
			showChallenge("gotItemHollowedDice");
		}
	}
	if (rarity == 4 && !global.meta.challenges.gotItemFoolsGold) {
		showChallenge("gotItemFoolsGold");
		global.meta.challenges.gotItemFoolsGold = true;
	}
	if (oItemManager.hasDoubleOrNothing) {
		array_push(oItemManager.donArray, object_index)
	}
}
if (shopItem && validForReroll) {
	var rar = findItemRarity(object_index);
	refreshItem(rar, object_index);
}
if (runeSourced) {
	switch (global.difficulty) {
		case 1:
		global.lifestats.runeProgressed += 0.5;
		break;
		
		case 2:
		global.lifestats.runeProgressed++;
		break;
		
		case 3:
		global.lifestats.runeProgressed += 1.5;
		break;
		
		case 4:
		global.lifestats.runeProgressed += 2;
		break
	} 
	
	checkRoomLevelProg("rune");
}