if(animation == "fade") {
	draw_set_color(c_black);
	var prevOpacity = draw_get_alpha()
	draw_set_alpha(opacity);
	draw_rectangle(0,0,display_get_gui_width(),display_get_gui_height(),false)

	draw_set_alpha(prevOpacity);
}
if(animation == "doorOpen") {
	draw_set_color(c_black);
	var prevOpacity = draw_get_alpha()
	draw_set_alpha(opacity);
	draw_rectangle(0,0,(display_get_gui_width()/2-xLeft),display_get_gui_height(),false)
	draw_rectangle(display_get_gui_width()/2+xRight,0,display_get_gui_width(),display_get_gui_height(),false)

	draw_set_alpha(prevOpacity);
}
if(animation == "slideLeft") {
	draw_set_color(c_black);
	var prevOpacity = draw_get_alpha()
	draw_set_alpha(opacity);
	draw_rectangle(0-xLeft,0,(display_get_gui_width()-xLeft),display_get_gui_height(),false)
	draw_set_alpha(prevOpacity);
}
if(animation == "slideRight") {
	draw_set_color(c_black);
	var prevOpacity = draw_get_alpha()
	draw_set_alpha(opacity);
	draw_rectangle(0+xRight,0,(display_get_gui_width()+xRight),display_get_gui_height(),false)
	draw_set_alpha(prevOpacity);
}
if(animation == "slideUp" or animation == "slideDown") {
	draw_set_color(c_black);
	var prevOpacity = draw_get_alpha()
	draw_set_alpha(opacity);
	draw_rectangle(0,0-yUp,(display_get_gui_width()),display_get_gui_height()-yUp,false)
	draw_set_alpha(prevOpacity);
}

if(debug) {
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_set_halign(fa_center);
	draw_text(display_get_gui_width()/2,display_get_gui_height/3,"Opacity: "+string(opacity)+
	". XLeft and XRight: "+string(xLeft)+" "+string(xRight)+". yUp: "+string(yUp));
	draw_text(display_get_gui_width()/2,display_get_gui_height/3+40,
	"Blackscreen? "+string(blackScreen));
	draw_text(display_get_gui_width()/2,display_get_gui_height/3+20,
	"Animation "+animation);
	
}