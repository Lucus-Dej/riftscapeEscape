draw_self();
if (img != noone) {
	draw_sprite_ext(img, index, x-sprite_width*0.3, y, 1, 1, 0, c_white, 1)
}
if (drawText != noone) {
	draw_text_ext_transformed(x - string_width(drawText) * 0.65, y-sprite_height*0.25, drawText, 4, 1024, 1.5, 1.5, 0);
}