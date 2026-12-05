///@description > Confirms all item usage.
//0 -> Item Not Selected
//1 -> Item Selected, Not Confirmed
//2 -> Item Selected and Confirmed
if(ds_list_size(currentPlayerInventory) > 0) {
	if(debug && showInventory) {
		show_debug_message(hoveredItemName);
	}
	if(showInventory) {
		if(confirmUseItem == 2) {
			//Insert use item script here.
			if(hoveredItemName == "Weighed Die" && global.isNextDieWeighed) {
				GUIErrorMessage = "Die is already weighed!";
				confirmUseItem = 0;
				show_debug_message("Die is already weighed!");
			}
			else if (hoveredItemName == "Cursed Die" and global.whosCursed[targetedPlayer-1]) {
				GUIErrorMessage = "Player "+ string(targetedPlayer)+" is already cursed!";
				confirmUseItem = 0;
				show_debug_message(GUIErrorMessage);
			}
			else {
				scr_useItem(global.playerTurn,hoveredItemName,targetedPlayer);
				confirmUseItem = 0;
				show_debug_message("Using "+hoveredItemName);
				ds_list_delete(currentPlayerInventory,hoveredItem);
			}
		}
		else {
			if(GUIErrorMessage == "") {
				confirmUseItem++;
			}
		}
	}
}