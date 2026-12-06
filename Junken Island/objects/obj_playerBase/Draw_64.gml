///@description  Displays text if the player isn't ready.
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);
if(!isPlayerReady && global.playerTurn == playerNumber && global.turnReady && global.UIVisibility) { draw_text(display_get_gui_width()/2,display_get_gui_height()/2,"Press space to continue."); }