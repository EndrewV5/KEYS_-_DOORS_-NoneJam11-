


//se a porta ta aberta
if (open_door) alarm[1]=1; //toca alarme 1


if (room!=rm_menu and room!=rm_12 and room!=rm_end){
	//se a porta estive aberta
	if (open_door) global.level++; //aumenta número do level
}