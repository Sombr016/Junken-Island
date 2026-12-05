hovering = position_meeting(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), id);

if (hovering && mouse_check_button_pressed(mb_left)) 
{
	clicked = true;
} 

if(clicked && instance_exists(obj_itemInventory)) {
	inventoryOpen = !inventoryOpen;
	obj_itemInventory.showInventory = !obj_itemInventory.showInventory;
	show_debug_message(obj_itemInventory.showInventory);
	clicked = false;
}

if(show) {
	image_alpha = 1;
}
else {
	image_alpha = 0;
}