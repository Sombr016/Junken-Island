///@description Returns whether or not a player is at a gate.
///@param INT playerBoardPosition -  An integer representation of a player's board position.
///@param INT numOfGates -  How many gates are in the game.
function scr_isPlayerAtGate(playerBoardPosition,numOfGates){
	if(array_length(global.gatesActive) < 1) {
		return 0;
	}
	if(numOfGates <= 0) {
		return 0;
	}
	if(global.gatesActive == []) {
		return 0;
	}
	for(var i = 0; i < numOfGates; i++) {
		if(playerBoardPosition == global.gatesPosition[i] && global.gatesActive[i]) {
			//show_debug_message("Player is at a gate.");
			return (i+1);
		}
	}
	return 0;
}