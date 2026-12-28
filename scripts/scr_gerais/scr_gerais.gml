/// @function draw_and_click_button(txt, xx, yy, rspIndex, cor, sep, w)
/// @description Desenha um botão de resposta e verifica cliques


function draw_and_click_button(txt, xx, yy, rspIndex, cor, sep, w) {
	
	// ==================================================
    // CALCULOS
    // ==================================================
	
    var margem = 6;
	var _corte = 8; // Corte da sobra acima do texto

	// Área de colisão: sempre na escala base
	var _largura = string_width_ext(txt, sep, w) * 0.3;
	var _altura  = string_height_ext(txt, sep, w) * 0.3;

	var _x1 = xx - _largura / 2 - margem;
	var _y1 = yy - _altura / 2 - margem + _corte;
	var _x2 = xx + _largura / 2 + margem;
	var _y2 = yy + _altura / 2 + margem;

	var _colisao = point_in_rectangle(mouse_x, mouse_y, _x1, _y1, _x2, _y2);

	// Animação: muda só o texto
	var _alvo = (_colisao || cor == c_green)? 0.39 : 0.3;
	pgtScale[rspIndex] = lerp(pgtScale[rspIndex], _alvo, 0.2);
	var _escala = pgtScale[rspIndex];

	// Retângulo de teste
	// draw_set_alpha(0.2);
	// draw_rectangle(_x1, _y1, _x2, _y2, false);
	// draw_set_alpha(1);

    var _click = mouse_check_button_pressed(mb_left);


    // ==================================================
    // DESENHO
    // ==================================================

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_colour(cor);

    draw_text_ext_transformed(xx, yy, txt, sep, w, _escala, _escala, 0);

    draw_set_colour(c_white);

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);


    // ==================================================
    // RETORNO DO CLIQUE
    // ==================================================

    return (_colisao && _click);
}

/// @function Botao(sprite_botoes, x_inicial, y_inicial, total_linhas, total_colunas, distancia_entre_botoes)
/// @description Construtor de um objeto Botao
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
	
	static calc = function(){
	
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
			}
		}
		
		return noone;
	}
	
	/* Método responsável por desenhar os
	sprites das opções*/
	static drawSprite = function(array_opcoes = noone){

		var click = mouse_check_button_pressed(mb_left);
		var index = 0;
		var calculo = calc();
		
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
				
				if(index == calculo){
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
	static  drawCollision = function(){
	
		var index = 0
		for(var i=0; i<linhas; i++){
		for(var j=0; j<colunas; j++){
				
				var x1 = xx - tamX/2 +(tamX+dist)*j;
				var x2 = xx + tamX/2 +(tamX+dist)*j;
				
				var y1 = yy - tamY/2 -(tamY+dist)*i;
				var y2 = yy + tamY/2 -(tamY+dist)*i;
				
				draw_rectangle_colour(x1, y1, x2, y2, c_red, c_red, c_red, c_red, false);
				draw_rectangle_colour(x1, y1, x2, y2, c_black, c_black, c_black, c_black, true);
				
				index++
		}}
	}
	
	#region "Draw text" não utilizado
	//static drawText = function(array, xx, yy, linhas, colunas, tam, dist){
		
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
	#endregion
}

/// @function correcaoFile(nmFile)
/// @description Salva as questões respondidas incorretamente

function correcaoFile(nmFile) {

    /*
    Nome da pasta onde serão guardadas
    as correções da matéria especificada
    */

    var _pasta = $"Respostas erradas/{nmFile}/";


    /*
    Verifica se a pasta existe.
    Se não, cria a pasta para as
    correções da matéria estudada
    */

    if (!directory_exists(_pasta)) {
        directory_create(_pasta);
    }


    // DEFINE O NOME DO ARQUIVO DE CORREÇÃO
    var _nmFile = $"{_pasta}{nmFile} Correcao.txt";


    // LOOP QUE NUMERA OS ARQUIVOS EM SUA ORDEM DE CRIAÇÃO
    for (var i = 1; file_exists(_nmFile); i++) {

        _nmFile = $"{_pasta}{nmFile} Correcao{i}.txt";
    }


    // CRIA OU ABRE O ARQUIVO DE TEXTO COM AS PERGUNTAS CORRIGIDAS
    var _file = file_text_open_write($"{_nmFile}");


    // ESCREVE O TEXTO
    file_text_write_string(_file, erroList);


    // FECHA O ARQUIVO
    file_text_close(_file);
}

/// @function draw_questions(txPgt)
/// @description Desenha as perguntas com ajuste automático de escala

function draw_questions(txPgt) {

    var txSep = 80;
    var txEscMax = 0.4;
    var maxLinhas = 15;


    // ÁREA FIXA NA TELA
    var areaLarg = 1100 * txEscMax;
    var areaAlt = (string_height("M") + (maxLinhas - 1) * txSep) * txEscMax;


    var txScale = txEscMax;
    var txLarg = areaLarg / txScale;


    // CORREÇÃO DE ESCALA E LARGURA DO TEXTO DA PERGUNTA
    if (string_height_ext(txPgt, txSep, txLarg) * txScale > areaAlt) {

        var _min = 0.01;
        var _max = txEscMax;

        repeat (12) {

            var _meio = (_min + _max) / 2;

            if (string_height_ext(txPgt, txSep, areaLarg / _meio) * _meio <= areaAlt) {

                _min = _meio;
            }
            else {

                _max = _meio;
            }
        }

        txScale = _min;
        txLarg = areaLarg / txScale;
    }


    // DESENHO DA PERGUNTA
	
    draw_text_ext_transformed(25, 100, txPgt, txSep, txLarg, txScale, txScale, 0);
}