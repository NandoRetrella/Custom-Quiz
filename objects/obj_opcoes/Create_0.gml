/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

salvar_configs = function(){
	
	var json = {
		tema: opcoes[1]
	}
	
	var arquivo = file_text_open_write("config.json");
	
	file_text_write_string(arquivo, json_stringify(json));

	file_text_close(arquivo);
};

if(!file_exists("config.json")){
	
	var json = {
		tema: false
	}
	
	var arquivo = file_text_open_write("config.json");
	
	file_text_write_string(arquivo, json_stringify(json));

	file_text_close(arquivo);
}

var arquivo = file_text_open_read("config.json");

var conteudo = file_text_read_string(arquivo);

var json = json_parse(conteudo);

file_text_close(arquivo);

// Tamanho da tela equivalente a resolução do monitor
var pc = .8
var display_w = display_get_width() * pc;
var display_h = display_get_height() * pc;

window_set_size(display_w, display_h)
surface_resize(application_surface, display_w, display_h)

// FUNÇÕES DOS BOTOES

opcoes = array_create(12, true);
opcoes[0] = false;
opcoes[1] = json.tema;

var xx = (display_w) - 60;
var yy = (display_h) - 60;
botao = new Botao(spr_botao_tema, xx, yy, 3, 1, -64);
