item = noone;
if (global.meta.roomLvl.shop > 1) {
	bought = false;
	price = 999;
	var i = irandom(array_length(oItemManager.pageArray)-1);
	item = oItemManager.pageArray[i];
	price = 2;
	var newItem = instance_create_layer(x, y, "Items", item, {price: price, RoomID: 999})
	newItem.shopItem = true;
	newItem.validForReroll = false;
}
