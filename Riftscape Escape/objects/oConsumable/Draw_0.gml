if (oPlayerManager.hasFirstPRune) {
	if (!instance_exists(oCamera)) {
	exit;
}
	var dir = oCamera.direction-90;

	var matrix = matrix_build(x, y, 24, 90+oCamera.tilt*zTilt, 0, dir, 1, 1, 1);

	matrix_set(matrix_world, matrix);

	draw_sprite_ext(sprite_index, image_index, 0, 0, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

	matrix_set(matrix_world, matrix_build_identity());
} else {
	if (oItemManager.hasMetalDetector) {
		draw_sprite_ext(sMetalDetectorAura, metalDetectorIndex, x, y, 2, 2, 0, c_white, 1);
		metalDetectorIndex++;
		if (metalDetectorIndex > 20) {
			metalDetectorIndex -= 20;
		}
	}
	draw_self();
}