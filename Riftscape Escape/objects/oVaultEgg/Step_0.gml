existence--;
if (existence <= 0) {
	if (!instance_exists(bank))
	bank =instance_create_layer(x, y, "Instances", oXPVault);
	
	//if (image_alpha >= 0.1) {
	//	image_alpha -= 0.02;
	//}
} else {
	if (image_alpha < 1) {
		image_alpha += 0.05;
	}
}