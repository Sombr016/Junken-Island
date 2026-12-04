///@description Checks every 10 frames to see if the item needs to be destroyed.

for(var i = 0; i < array_length(global.playerTilePositions); i++) {
	if(global.itemsOnBoard[i][0] == boardPosition && global.itemsOnBoard[i][1] == -1) {
		instance_destroy();
	}
}