hit = other;
if (!ds_exists(damagedList, ds_type_map)) {
	damagedList = ds_map_create();
}
if (!ds_map_exists(damagedList, hit.id)) {
	ds_map_add(damagedList, hit.id, true);
	with (other) {
		dragDir = point_direction(x, y, other.x, other.y)+180;
		dragPower = 12;
		dragTimer = 24;
		path_end();
	}
	
	show_debug_message(" I HAVE BEEN HIT")
}
