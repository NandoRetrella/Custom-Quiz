
draw_set_font(Font1)
randomise()

global.lista = 0
//global.acertos = 0
//global.tema = 0

function draw_and_click_button(){
	
	/// @function draw_and_click_button(txt, xx, yy, escala)
	/// @param {string} txt     Texto do botão
	/// @param {real} x        Posição X central
	/// @param {real} y        Posição Y central
	/// @param {real} escala    Escala do texto
	/// @returns {bool}         Retorna true se clicou
	
	var txt = argument0;

	var xx = argument1;
	var yy = argument2;

	var escala = argument3;
	var margem = 6;
	
	// medidas do texto em escala
	var w = string_width(txt) * escala;
	var h = string_height(txt) * escala;
	
	//Se não existir a instancia, ela será criada
	if !variable_instance_exists(id, string(txt) + "_scale"){
		variable_instance_set(id, string(txt) + "_scale", escala)
	}
	
	var _scale = variable_instance_get(id, string(txt) + "_scale")
	var _colisao = point_in_rectangle(mouse_x, mouse_y, xx - w/2 - margem, yy - h/2 - margem, xx + w/2 + margem, yy + h/2 + margem);
	var _click = mouse_check_button_pressed(mb_left);
	
	//Se colidir com o botão
	if _colisao or cor = c_green{
		variable_instance_set(id, string(txt) + "_scale", lerp(_scale, escala * 1.3, 0.2))
		escala = variable_instance_get(id, string(txt) + "_scale")
		var w = string_width(txt) * escala;
		var h = string_height(txt) * escala;
	}
	else{
		variable_instance_set(id, string(txt) + "_scale", lerp(_scale, escala, 0.2))
		escala = variable_instance_get(id, string(txt) + "_scale")
		var w = string_width(txt) * escala;
		var h = string_height(txt) * escala;
	}
	
	
	//// desenha retângulo centralizado
	//draw_set_color(c_black);
	//draw_rectangle(xx - w/2 - margem, yy - h/2 - margem, xx + w/2 + margem, yy + h/2 + margem, false);
	//draw_set_color(c_gray);
	//draw_rectangle(xx - w/2 - margem / 1.9, yy - h/2 - margem / 1.9, xx + w/2 + margem / 1.9, yy + h/2 + margem / 1.9, false);

	// configura alinhamento para centro
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);

	// desenha texto transformado
	draw_set_color(cor);
	draw_text_ext_transformed(xx, yy, txt, 70, 3000, escala, escala, 0);
	draw_set_colour(c_white)

	// opcional: resetar alinhamento pra evitar bagunça em outros draws
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	
	if _colisao and _click{
		return true;
	}
	
	return false;
}
	
function correcaoFile(nmFile)
{
	/*
	Nome da pasta onde serão guardadas 
	as correções da matéria especificada */
	var _pasta = $"erradas/{nmFile}/"
		
	/*
	Verifica se a pasta existe.
	Se não, cria a pasta para as 
	correções da matéria estudada */
	if(!directory_exists(_pasta)){
		directory_create(_pasta);
	}
		
	// Define o nome do arquivo de correção:
	var _nmFile = $"{_pasta}{nmFile} Correcao.txt";
		
	// LOOP que numera os arquivos em sua ordem de criação
	for(var i=1; file_exists(_nmFile); i++){
		_nmFile = $"{_pasta}{nmFile} Correcao{i}.txt";
	}
		
	// Cria ou abre o arquivo de texto com as perguntas corrigidas;
	var _file = file_text_open_write($"{_nmFile}");
		
	// Escreve escreve o texto no arquivo
	file_text_write_string(_file, erroList);
    
	// 4. Fecha o arquivo (MUITO IMPORTANTE para salvar as alterações)
	file_text_close(_file);
}