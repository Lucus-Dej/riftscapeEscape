runeItem = noone;
if (global.meta.roomLvl.shop > 1) {
	bought = false;
	price = 999;
	runeItem = oFreeRuneItem;
	price = 2;
	var newItem = instance_create_layer(x, y, "Items", runeItem, {price: price, RoomID: 99})
	newItem.shopItem = true;
	newItem.validForReroll = false;
}
