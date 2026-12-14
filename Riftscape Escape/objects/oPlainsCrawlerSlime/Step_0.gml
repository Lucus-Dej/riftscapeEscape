
existance--;
if (existance <= 0) {
	instance_destroy();
}

if (existance <= existanceTotal*0.5 ) {
	if (image_xscale > 0) {
		image_yscale -= 0.01;
		image_xscale -= 0.01;
	} else {
		instance_destroy();
	}
} else {
	image_yscale += 0.005;
	image_xscale += 0.005;
	if (image_alpha < 1) {
		image_alpha += 0.05;
	}
}
