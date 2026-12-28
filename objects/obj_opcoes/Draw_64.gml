/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

botao.drawSprite(opcoes);

var text_list = [
	"Opções",
	"Temas",
	$"Clique para copiar o caminho dos arquivos JSON\n({game_save_id})"
]

var botoes = botao.calc();
if(botoes != noone && botoes < array_length(text_list)){
	draw_set_halign(fa_right);
	draw_set_valign(fa_bottom);
				
	var _x = window_mouse_get_x()-10;
	var _y = window_mouse_get_y()-20;
	var cor = (opcoes[1])? c_white : c_black;
	
	draw_text_transformed_colour(_x, _y, text_list[botoes], .5, .5, 0, cor, cor, cor, cor, 1);
	
	draw_set_valign(fa_top);
	draw_set_halign(fa_left);
}