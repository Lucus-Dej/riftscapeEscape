if (oItemManager.hasVirstEssence && object_index != oDepictionOfSeraphim) {
	randomItem = true;
}
costString = " Item Luck";
if (oItemManager.hasBloodTranfusion) {
	costString = "% Max HP";
}
if (idleTime > 0) {
	idleTime--;
} else if (randomItem && validForRandom) {
	var newitem = rollItem(false, itemSearchType.random, false);
	if (newitem != undefined) {
		var newPrice = findItemRarity(newitem)*3+2;
		var theNew = instance_create_layer(x, y, "Items", newitem, {RoomID: RoomID, randomItem: true, price: newPrice});
		theNew.shopItem = shopItem;
		theNew.clearID = clearID;
		
		instance_destroy()
	}
}
if (displayDesc) {
	displayItemFunction(object_index);
}