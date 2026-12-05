/// @description draws button with shader or not
if(isGray){
	shader_set(shd_grayscale);
	draw_self();
	shader_reset();
	
} else if (!creditsOpen){
	draw_self()
}