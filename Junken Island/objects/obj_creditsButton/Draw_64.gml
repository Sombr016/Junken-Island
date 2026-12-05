if(creditsOpen) {
	draw_set_color(c_white)
	draw_rectangle(display_get_gui_width()/4-5,display_get_gui_height()/4-5,display_get_gui_width()-display_get_gui_width()/4+5,display_get_gui_height()-display_get_gui_height()/4+5,false)
	draw_set_color(c_teal)
	draw_rectangle(display_get_gui_width()/4,display_get_gui_height()/4,display_get_gui_width()-display_get_gui_width()/4,display_get_gui_height()-display_get_gui_height()/4,false)
	var prevFont = draw_get_font();
	draw_set_font(TurnTextFont);
	draw_set_color(c_white);
	draw_text_transformed(display_get_gui_width()/4+10,display_get_gui_height()/4+10,
	"CREDITS",
	1.5,1.5,0);
	for(var i = 0; i < array_length(credits); i++) {
		draw_text_transformed(display_get_gui_width()/4+10,display_get_gui_height()/4+75+50*i,
		credits[i],
		1,1,0);
	}
	draw_set_font(prevFont);
}
