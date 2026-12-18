if (instance_exists(host)) {
	x = host.x;
	y = host.y;
	
	//image_angle = host.image_angle;
	var ang = point_direction(x, y, oMouseTracker.x, oMouseTracker.y);
	var extX = x + lengthdir_x(2500, ang);
	var extY = y + lengthdir_y(2500, ang)
	image_xscale = point_distance(x, y, extX, extY)
}