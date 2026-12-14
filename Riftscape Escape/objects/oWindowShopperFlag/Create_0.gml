item = noone;

bought = false;
price = 999;

item = rollItem(false, itemSearchType.boss);
price = findItemRarity(item)*3+1
var newItem = instance_create_layer(x, y, "Items", item, {price: price, RoomID: RoomID})
newItem.shopItem = true;