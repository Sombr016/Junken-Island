for(var i = 0; i < array_length(global.playerTilePositions); i++) {
	if(global.playerTilePositions[i] == boardPosition) {
		instance_destroy();
	}
}