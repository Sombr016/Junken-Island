if(!debug) {
	instance_destroy();
}

hovering = position_meeting(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), id);

if (hovering && mouse_check_button_pressed(mb_left)) 
{
	clicked = true;
} 

if(clicked) {
	scr_addItemToInventory(global.playerTurn,irandom_range(0,3));
	clicked = false;
}
