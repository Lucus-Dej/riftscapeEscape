for (var i = 0; i < array_length(donArray); i++) {
	//show_debug_message(donArray)
	var donCheck = irandom_range(1, 100);
	if (donCheck > 50) {
		oItemManager.luckBonus += 0.5;
		var item = rollItem(true);
		var spawn = instance_create_layer(oPlayerSpawnPoint.x, oPlayerSpawnPoint.y, "Instances", item);
	} else {
		oItemManager.luckBonus -= 0.5;
	}
	array_delete(donArray, i, 1);
}
//show_debug_message("FOOLS GOLD ITEM "+string(foolsGoldItem));
//show_debug_message("HAS FOOLS GOLD "+string(hasFoolsGold));
//show_debug_message("FOOLS GOLD TIMER  "+string(foolsGoldTimer));
if (foolsGoldItem != noone) {
	if (foolsGoldTimer > 0) {
		foolsGoldTimer--;
	} else {
		itemRemove(foolsGoldItem);
	}
}

if (hasPiggyBank) {
	piggyBankLuck += 2.5;
}
if (hasItemsPlus) {
	luckBonus -= 0.2;
}