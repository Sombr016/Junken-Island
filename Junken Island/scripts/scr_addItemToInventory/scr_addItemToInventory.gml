function scr_addItemToInventory(playerNum,itemToAdd){
	switch(playerNum) {
		case 1:
			if(object_exists(obj_itemInventory)) {
				ds_list_add(obj_itemInventory.player1Inventory,obj_itemInventory.allItems[itemToAdd])
				show_debug_message("Added "+obj_itemInventory.allItems[itemToAdd].name+" to Player 1 Inventory!");
			}
			break;
		case 2:
			if(object_exists(obj_itemInventory)) {
				ds_list_add(obj_itemInventory.player2Inventory,obj_itemInventory.allItems[itemToAdd])
				show_debug_message("Added "+obj_itemInventory.allItems[itemToAdd].name+" to Player 2 Inventory!");
			}
			break;
		case 3:
			if(object_exists(obj_itemInventory)) {
				ds_list_add(obj_itemInventory.player3Inventory,obj_itemInventory.allItems[itemToAdd])
				show_debug_message("Added "+obj_itemInventory.allItems[itemToAdd].name+" to Player 3 Inventory!");
			}
			break;
		case 4:
			if(object_exists(obj_itemInventory)) {
				ds_list_add(obj_itemInventory.player4Inventory,obj_itemInventory.allItems[itemToAdd])
				show_debug_message("Added "+obj_itemInventory.allItems[itemToAdd].name+" to Player 4 Inventory!");
			}
			break;
	}

}
