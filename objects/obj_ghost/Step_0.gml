


//se direção for 1 (direita)
if (move==1){
	//se passou do limite esquerda ou direita
	if (x>start_x+dist) dir=-1;
	if (x<start_x) dir=1;
	
	x+=walk_spd*dir; //move
	image_xscale=dir; //vira imagem
	
//senão se direção for 2 (esquerda)
}else if (move==2){
	//se passou do limite (cima ou baixo)
	if (y>start_y+dist) dir=-1;
	if (y<start_y) dir=1;
	
	y+=walk_spd*dir; //move
}