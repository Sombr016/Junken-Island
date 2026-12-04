if(currGateState == gateState.closed) {
	image_speed = 1;
	sprite_index = gateClosedSprite;
}
if(currGateState == gateState.opening) {
	sprite_index = gateOpeningSprite;
	if(image_index >= image_number-1) {
		image_speed = 0;
		alarm[0] = 30;
		global.gatesActive[gateNumber-1] = false;
	}
}
if(currGateState == gateState.open) {
	image_speed = 1;
	sprite_index = gateOpenSprite;
}