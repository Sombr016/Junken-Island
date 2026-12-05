///@description Gameboard Cheat Codes

//Debug. Automatically sets the next turn.
if(keyboard_check_pressed(ord("O"))) {
	if(global.playerTurn >= players) {
		global.playerTurn = 1;
	}
	else {
		global.playerTurn++;
	}
	show_debug_message("Player "+string(global.playerTurn)+" is now up!");
}

//Debug. Stops all player turns and turns off player dicerolling.
if(keyboard_check_pressed(ord("T"))) {
	stopTurns = !stopTurns;
	global.turnReady = !global.turnReady;
}

//Debug. Toggles the player square overlapping check.
if(keyboard_check_pressed(ord("U"))) {
	doOverlapCheck = !doOverlapCheck
}

//Debug. Restarts the room. Set to E because Alt+R opens up nVidia stats.
//Currently doesn't ACTUALLY restart the room, since a lot of global variables determine room state.
if(keyboard_check_pressed(ord("E"))) {
	room_restart()
}

//Debug. Restarts the game.
if(keyboard_check_pressed(ord("W"))) {
	game_restart()
}

if(keyboard_check_pressed(ord("H"))) {
	if(global.gatesActive != []) {
	global.gatesActive[0] = !global.gatesActive[0];
	}
}
if(keyboard_check_pressed(ord("J"))) {
	if(global.gatesActive != []) {
	global.gatesActive[1] = !global.gatesActive[1];
	}
}
if(keyboard_check_pressed(ord("K"))) {
	if(global.gatesActive != []) {
	global.gatesActive[2] = !global.gatesActive[2];
	}
}

if(keyboard_check_pressed(ord("0"))) {
	//show_debug_message("FUCK YOU!"); I was trying to do + and - for this, but it didn't work and I got angry.
	global.speedMult = global.speedMult + 0.1;
}

if(keyboard_check_pressed(ord("B"))) {
	//show_debug_message("FUCK YOU!"); I was trying to do + and - for this, but it didn't work and I got angry.
	debug = !debug;
}


if(keyboard_check_pressed(ord("9"))) {
	global.speedMult = global.speedMult - 0.1;
}
