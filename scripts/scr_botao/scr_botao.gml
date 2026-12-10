
function Botao(sprite_botoes, x_inicial, y_inicial, total_linhas, total_colunas, distancia_entre_botoes) constructor {
	
	sprite = sprite_botoes
    xx = x_inicial;
    yy = y_inicial;
    linhas = total_linhas;
    colunas = total_colunas;
    dist = distancia_entre_botoes;
	scale = array_create(linhas*colunas, 1);
	
	tamX = sprite_get_width(sprite);
	tamY = sprite_get_height(sprite);
	
	calc = function(){
	
		var index = 0
		for(var i=0; i<linhas; i++){
		for(var j=0; j<colunas; j++){
				
				var x1 = xx - tamX/2 +(tamX+dist)*j;
				var x2 = xx + tamX/2 +(tamX+dist)*j;
				
				var y1 = yy - tamY/2 -(tamY+dist)*i;
				var y2 = yy + tamY/2 -(tamY+dist)*i;
				
				var verX = (window_mouse_get_x() > x1 && window_mouse_get_x() < x2);
				var verY = (window_mouse_get_y() > y1 && window_mouse_get_y() < y2);
				
				if(verX && verY) return index;
				index++
		}}
		
		return noone;
	}
	
	/* Método responsável por desenhar os
	sprites das opções*/
	drawSprite = function(array_opcoes = noone){

		var index = 0;
	
		for(var i=0; i<linhas; i++){
		for(var j=0; j<colunas; j++){
				
				var _x = xx+(tamX+dist)*j;
				var _y = yy-(tamY+dist)*i;
					
				var img = 0
				var _c = c_white;
				
				if(array_opcoes != noone){
					if(array_opcoes[index] == false) _c = c_ltgray;
				
					switch(index){
						case 1: img = (array_opcoes[index])? 1 : 2;
						break;
					
						case 2: img = 3;
						break;
					}
				}
				else img = index;
				
				var click = mouse_check_button_pressed(mb_left);
				
				if(index == calc()){
					if(click) scale[index] = 0.9;
					
					scale[index] = lerp(scale[index], 1.2, .3);
				}
				else scale[index] = lerp(scale[index], 1, .2);;
				
				draw_sprite_ext(sprite, img, _x, _y, scale[index], scale[index], 0, _c, 1);
				index++
		}}
		
		draw_sprite_ext(sprite, 0, xx, yy, scale[0], scale[0], 0, c_white, 1);
	}
	
	/*FUNÇÃO RESPONSÁVEL POR DESENHAR A
	COLISÃO DOS SPRITES DURANTE TESTES*/
	drawCollision = function(){
	
		var index = 0
		for(var i=0; i<linhas; i++){
		for(var j=0; j<colunas; j++){
				
				var x1 = xx - tamX/2 +(tamX+dist)*j;
				var x2 = xx + tamX/2 +(tamX+dist)*j;
				
				var y1 = yy - tamY/2 +(tamY+dist)*i;
				var y2 = yy + tamY/2 +(tamY+dist)*i;
				
				draw_rectangle_colour(x1, y1, x2, y2, c_red, c_red, c_red, c_red, false);
				draw_rectangle_colour(x1, y1, x2, y2, c_black, c_black, c_black, c_black, true);
				
				index++
		}}
	}
	
	//drawText = function(array, xx, yy, linhas, colunas, tam, dist){
		
	//	var index = 0
		
	//	for(var i=0; i<linhas; i++){
	//	for(var j=0; j<colunas; j++){
				
	//			var x1 = xx - tam/2 +(tam+dist)*j;
	//			var x2 = xx + tam/2 +(tam+dist)*j;
				
	//			var y1 = yy - tam/2 +(tam+dist)*i;
	//			var y2 = yy + tam/2 +(tam+dist)*i;
        
	//			draw_rectangle(x1, y1, x2, y2, false)
	//			draw_text_transformed_colour(x1+8, y1,  array[index], 3, 3, 0, c_black, c_black, c_black, c_black, 1)
	//			index++;
	//	}}
	//}
}