if(startAnimation) {
	if(animation == "fade") {
		if(blackScreen) {
			if(opacity < 1) {
				opacity = opacity + opacityRate
			}
		}
		else {
			if(opacity > 0) {
				opacity = opacity - opacityRate
			}
		}
	}
	if(animation == "doorOpen") {
		if(blackScreen) {
			if(xLeft > 0) {
				xLeft = xLeft - movingRate;
				xRight = xRight - movingRate;
			}
		}
		else{
			if(xLeft <= display_get_gui_width()/2) {
				xLeft = xLeft + movingRate;
				xRight = xRight + movingRate;
			}
		}
	}
	if(animation == "slideLeft") {
		if(blackScreen) {
			if(xLeft > 0) {
				xLeft = xLeft - movingRate;
			}
		}
		else{
			if(xLeft <= display_get_gui_width()) {
				xLeft = xLeft + movingRate;
			}
		}
	}
	if(animation == "slideRight") {
		if(blackScreen) {
			if(xRight > 0) {
				xRight = xRight - movingRate;
			}
		}
		else{
			if(xRight <= display_get_gui_width()) {
				xRight = xRight + movingRate;
			}
		}
	}
	if(animation == "slideUp") {
		if(blackScreen) {
			if(yUp > 0) {
				yUp = yUp - movingRate;
			}
		}
		else{
			if(yUp < display_get_gui_height()) {
				yUp = yUp + movingRate;
			}
		}
	}
	if(animation == "slideDown") {
		if(blackScreen) {
			if(yUp < 0) {
				yUp = yUp + movingRate;
			}
		}
		else{
			if(yUp >= display_get_gui_height()) {
				yUp = yUp - movingRate;
			}
		}
	}
}