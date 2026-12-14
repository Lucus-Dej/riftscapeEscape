item = noone;

bought = false;
price = 999;

item = oFreeRuneItem;
price = -6
var newItem = instance_create_layer(x, y, "Items", item, {price: price, RoomID: RoomID})
newItem.shopItem = true;