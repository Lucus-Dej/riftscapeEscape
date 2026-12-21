draw_self();
draw_set_colour(c_white);
draw_set_font(fLevels);
draw_set_alpha(image_alpha)
if (drawText != noone) {
	draw_text_ext_transformed(x - string_width(drawText) * 0.75, y-sprite_height*0.2, drawText, 4, 1024, 1.5, 1.5, 0);
}
draw_set_alpha(1)
/*
for (var i = 0; i < 3; i++) {
		var yStart = y+initYOffest+spacing*i
		if (i < draw.tierNum) {
			draw_sprite_ext(sButtonLevel, 0, x, yStart, xScale, yScale, 0, c_white, 1)
			draw_text_ext_transformed(x - string_width(draw.descs[i]), yStart-30, draw.descs[i], 4, 1024, 2, 2, 0);
		} else {
			draw_sprite_ext(sButtonLocked, 0, x, yStart, xScale, yScale, 0, c_white, 1)
			draw_text_ext_transformed(x - string_width("LOCKED"), yStart-30, "LOCKED", 4, 1024, 2, 2, 0);
		}
		
		
	}