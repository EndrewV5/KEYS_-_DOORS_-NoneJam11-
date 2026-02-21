


//se estive no chão
var _ground=place_meeting(x, y+1, [colid_ts, obj_block_broken]);
if (_ground){
	//se tempo de pulo for maior que 0
	if (jump_time>0){jump_time--} //diminuir tempo de pulo
	else{
		dir*=-1; //inverte direção
		vspd-=jump_pw; //pula
		jump_time=60*1; //reseta tempo de pulo
		image_xscale=dir; //vira image
	}
	sprite_state="Idle";  //estado de sprite parado
}else{
	x+=walk_spd*dir; //anda
	sprite_state="Jump"; //estado de sprite pulando
	vspd+=grav; //gravidade
}


//colisão y
if place_meeting(x, y+vspd, [colid_ts, obj_block_broken]){
	while !place_meeting(x, y+sign(vspd), [colid_ts, obj_block_broken]){y+=sign(vspd)}
	vspd=0;
}y+=round(vspd);

//
switch(sprite_state){
	case "Idle": //parado
		sprite_index=spr_slime_idle; //sprite parado
	break;
	
	case "Jump": //pulando
		sprite_index=spr_slime_jump; //sprite pulando
	break;
}