/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

if(perguntas_ia != noone) exit;

var pc = .8
var display_w = display_get_width() * pc / 2;
var display_h = display_get_height() * pc / 2;
	
draw_set_halign(fa_center); draw_set_valign(fa_bottom);

var _c = (obj_opcoes.opcoes[1])? c_black : c_white;
var _txt = $"Selecione um arquivo:\n{json_list[json_index]}"
draw_text_transformed_colour(display_w, display_h, _txt, .8, .8, 0, _c, _c, _c, _c, 1);

draw_set_halign(fa_left); draw_set_valign(fa_top);
	
setas.drawSprite();

//draw_line(display_w, 0, display_w, 2000);