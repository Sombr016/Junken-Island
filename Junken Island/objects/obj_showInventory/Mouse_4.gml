if(instance_exists(obj_itemInventory)) {
	obj_itemInventory.showInventory = !obj_itemInventory.showInventory;
	show_debug_message(obj_itemInventory.showInventory);
}