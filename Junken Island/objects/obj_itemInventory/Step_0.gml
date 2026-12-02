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