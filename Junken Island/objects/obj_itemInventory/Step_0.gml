///@description Multiple checks.

#region Makes sure that each player inventory doesn't exceed the maximum amount of slots.
if(ds_list_size(player1Inventory) > maxInventoryItems) {
	ds_list_delete(player1Inventory,maxInventoryItems);
}
if(ds_list_size(player2Inventory) > maxInventoryItems) {
	ds_list_delete(player2Inventory,maxInventoryItems);
}
if(ds_list_size(player3Inventory) > maxInventoryItems) {
	ds_list_delete(player3Inventory,maxInventoryItems);
}
if(ds_list_size(player4Inventory) > maxInventoryItems) {
	ds_list_delete(player4Inventory,maxInventoryItems);
}
#endregion
#region Switch case to determine what the current player inventory is.
//Thank god for memory pointers. ITSC 2181 FTW.
switch(global.playerTurn) {
	case 1:
		currentPlayerInventory = player1Inventory
		break;
	case 2:
		currentPlayerInventory = player2Inventory
		break;
	case 3:
		currentPlayerInventory = player3Inventory
		break;
	case 4:
		currentPlayerInventory = player4Inventory
		break;
}
#endregion

#region Hovered Item stuff.
//Numerical representation of the currently hovered item.
hoveredItem = clamp(hoveredItem, 0, ds_list_size(currentPlayerInventory)-1);

//Has the name for the current hovered item.
if(ds_list_size(currentPlayerInventory) > 0) {
	hoveredItemName = ds_list_find_value(currentPlayerInventory,hoveredItem).name;
}
else {
	hoveredItemName = "";
}

#endregion

if(room == MainMenu) {
	global.isTutorial = false;
	instance_destroy();
}
if(room == BattleRoom) {
	showInventory = false;
}
visible = true;