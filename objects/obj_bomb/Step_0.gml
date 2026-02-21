


//chão e parede
var _ground=place_meeting(x, y+1, [colid_ts, obj_block_broken]);
var _left_wall=place_meeting(x-1, y, [colid_ts, obj_block_broken]);
var _right_wall=place_meeting(x+1, y, [colid_ts, obj_block_broken]);

//se foi arremesada e toca no chão ou parede
if (draw_dist and (_ground or (_left_wall or _right_wall))){
	activate=true; //ativa bomba
	hspd=0;
	vspd=0;
}
//se não estive no chão a gravidade puxa
if (!_ground) vspd+=grav;


//se a bomba estive ativada
if (activate){
	//se sprite for da bomba
	if sprite_index==spr_bomb{
		if (!stop){
			alarm[1]=1;
			stop=true;
		}
	}
	sprite_index=spr_bomb_explosion;
	mask_index=spr_explosion; //mascara de colisão da distancia de explosão
}

//se imagem for da explosão da bomba
if (sprite_index==spr_bomb_explosion){
	//se termina animação
	if (image_index>image_number-1) instance_destroy(); //se destruir
	
//senão se sprite for luz da bomba
}else if(sprite_index==spr_bomb_light){
	//se termina animação
	if (image_index>image_number-1) sprite_index=spr_bomb; //volta para sprite normal
} 


//colisão x
if place_meeting(x+hspd, y, [colid_ts, obj_block_broken]){
	while !place_meeting(x+sign(hspd), y, [colid_ts, obj_block_broken]){x+=sign(hspd)}
	hspd=0;
}x+=hspd;

//colisão y
if place_meeting(x, y+vspd, [colid_ts, obj_block_broken]){
	while !place_meeting(x, y+sign(vspd), [colid_ts, obj_block_broken]){y+=sign(vspd)}
	vspd=0;
}y+=round(vspd);