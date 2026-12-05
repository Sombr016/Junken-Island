//Slot 0: Weighed Die
//Slot 1: Cursed Die
//Slot 2: Spring Board
//Slot 3: Wind Gust
switch(itemNumber) {
	case 0:
		sprite_index = spr_goldDice;
		image_speed = 0;
		image_index = image_number;
		break;
	case 1:
		sprite_index = spr_purpleDice;
		image_speed = 0;
		image_index = image_number;
		break;
	case 2:
		sprite_index = spr_springBoard;
		image_xscale = 0.5;
		image_yscale = 0.5;
		break;
	case 3:
		sprite_index = spr_windGust;
		image_xscale = 0.5;
		image_yscale = 0.5;
		break;
	default:
		instance_destroy();
}

x = path_get_point_x(boardPathReference,boardPosition);
y = path_get_point_y(boardPathReference,boardPosition);

image_alpha = 0;