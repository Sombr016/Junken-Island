///@description Adds item to a player's inventory


for(var i = 0; i < array_length(global.itemsOnBoard); i++) {
	if (playerBoardPosition == global.itemsOnBoard[i][0] and global.itemsOnBoard[i][1] >= 0) {
		scr_addItemToInventory(playerNumber,global.itemsOnBoard[i][1]);
		global.itemsOnBoard[i][1] = -1;
	}
}