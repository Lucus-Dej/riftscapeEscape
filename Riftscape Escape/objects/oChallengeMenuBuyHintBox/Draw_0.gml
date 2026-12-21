if (display && !global.do3d) {
	image_alpha = tempAlpha;
	//draw_text(x, y, y);
	draw_self();
	draw_set_colour(c_white);
	draw_set_font(fLevels);
	draw_set_halign(fa_center)

	draw_set_alpha(image_alpha)
	draw_text_ext_transformed(x, y-sprite_height*0.25, txt, 4, 1024, 2, 2, 0);
	draw_set_halign(fa_left)
	draw_set_alpha(1)
}
