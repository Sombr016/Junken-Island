/// @description draws button with shader or not
if(isGray){
	shader_set(shd_otherGray);
	draw_self();
	shader_reset();
	
} else{
	draw_self()
}