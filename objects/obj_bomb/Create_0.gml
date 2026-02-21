


//variaveis da bomba
colid_ts=layer_tilemap_get_id("Ts_Colid"); //pega tileset

hspd=0; //hspd
vspd=0; //velocidade y
grav=0.2; //gravidade

carried=false; // não esta sendo carregada
activate=false; //não esta ativada
draw_dist=false; //desenha distancia de esplosão

stop=false; //não tocou som

mask_index=spr_bomb; //mascara de colisão normal
alarm[0]=30;