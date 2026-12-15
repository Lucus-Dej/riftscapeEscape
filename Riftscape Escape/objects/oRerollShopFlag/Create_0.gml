item = noone;
if (global.meta.roomLvl.shop > 2) {
	
	item = oItemReroll;
	price = 3
	var newItem = instance_create_layer(x, y, "Items", item, {price: price, RoomID: RoomID})
	newItem.shopItem = true;
}
