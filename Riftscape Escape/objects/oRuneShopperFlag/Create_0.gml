item = noone;
if (global.meta.roomLvl.shop > 1) {
	bought = false;
	price = 999;
	item = oFreeRuneItem;
	price = 2;
	var newItem = instance_create_layer(x, y, "Items", item, {price: price, RoomID: 99})
	newItem.shopItem = true;
	newItem.validForReroll = false;
}
