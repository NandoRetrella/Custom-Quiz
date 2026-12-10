/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

botao.drawSprite(opcoes);

var text_list = [
	"Opções",
	"Temas",
	$"Clique para copiar o caminho dos arquivos JSON\n({game_save_id})"
]
		
if(botao.calc() != noone && botao.calc() < array_length(text_list)){
	draw_set_halign(fa_right);
	draw_set_valign(fa_bottom);
				
	var _x = window_mouse_get_x()-10;
	var _y = window_mouse_get_y()-20;
	draw_text_transformed_colour(_x, _y, text_list[botao.calc()], .5, .5, 0, c_black, c_black, c_black, c_black, 1);
	
	draw_set_valign(fa_top);
	draw_set_halign(fa_center);
}