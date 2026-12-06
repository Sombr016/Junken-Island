///@description Draws text.

if(gameWon && global.isTutorial) {
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_white)
	draw_text_transformed(display_get_gui_width()/2,display_get_gui_height()/2,
	"Player "+string(playerWon)+" has won the game!",
	4,4,0);
}

if(displayTurnText && global.playerTurn > 0 && alarm[2] < 0 && room == BoardRoom && global.UIVisibility) {
	var prevFont = draw_get_font();
	draw_set_font(TurnTextFont);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_white)
	draw_text_transformed(display_get_gui_width()/2,display_get_gui_height()*(9/10),
	"Player "+string(global.playerTurn)+" is now up!",
	2,2,0);
	draw_set_font(prevFont);
}


if(debug) {
	draw_set_halign(fa_right);
	draw_set_color(c_white);
	draw_text(display_get_gui_width()-10,30,
	"Current player turn: "+string(global.playerTurn));
	draw_text(display_get_gui_width()-10,50,
	"Player Positions: "+string(global.playerTilePositions));
	draw_text(display_get_gui_width()-10,70,
	"Is turn ready? "+string(global.turnReady));
	draw_text(display_get_gui_width()-10,90,
	"Alarm[0]: "+string(alarm[0])+
	" Alarm[2]: "+string(alarm[2])+
	" Alarm[3]: "+string(alarm[3]));
	draw_text(display_get_gui_width()-10,110,
	"Player Collision: "+string(doOverlapCheck));
}
if(global.UIVisibility) {
var prevText = draw_get_font();
draw_set_font(MiscFont);
draw_set_halign(fa_center);
draw_set_color(c_white);
draw_text(display_get_gui_width()/2,display_get_gui_height()/40,
"Global Speed Factor: "+string(global.speedMult));
draw_text_transformed(display_get_gui_width()/2,display_get_gui_height()/40+20,
"Press alt + 9 and alt + 0 to decrease or increase the multiplier.",
0.75,0.75,0);
draw_set_font(prevText);
}