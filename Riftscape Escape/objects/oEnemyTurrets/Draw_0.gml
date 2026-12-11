shader_set(shdHit);
shader_set_uniform_f(shader_get_uniform(shdHit, "flash"), flash);

if (oPlayerManager.hasFirstPRune) {
	if (!instance_exists(oCamera)) {
		exit;
	}
	var dir1 = oCamera.direction-90;

	var matrix = matrix_build(x, y, sprite_height/2, 90+oCamera.tilt*zTilt, 0, dir1, 1, 1, 1);

	matrix_set(matrix_world, matrix);

	draw_sprite_ext(sprite_index, image_index, 0, 0, image_xscale, image_yscale, 0, image_blend, image_alpha);

	matrix_set(matrix_world, matrix_build_identity());
} else {
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, dir-90, image_blend, image_alpha);
	if (dir > 360) {
		dir -= 360;
	}
}

shader_reset();