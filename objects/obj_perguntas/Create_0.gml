/// @description Inicialização do questionário

// Configurações iniciais
draw_set_font(Font1);
randomise();

global.lista = 0;
questao = 0;

pgtScale = array_create(4, 0.3);

erroQt = 0;
erroList = $"Caminho para o arquivo das correções: {game_save_id}\nQuestões que foram erradas:\n";

perguntas_ia = noone;


// --------------------------------------------------
// PASTA DOS JSONs
// --------------------------------------------------

pasta = game_save_id + "JSONs/";

if (!directory_exists(pasta)) {
    directory_create(pasta);
}


// --------------------------------------------------
// CRIANDO ARQUIVO DE EXEMPLO
// --------------------------------------------------

if (!file_exists(pasta + ".EXEMPLO.json")) {

    var exemplo = {
        nome: "JSON de exemplo.",

        questoes: [
            {
                pergunta: "1. Qual animal faz 'miau'?",
                Explicacao: "O gato é conhecido por fazer 'miau'.",
                respostas: ["Gato", "Cachorro", "Vaca", "Galinha"]
            },
            {
                pergunta: "2. Quantas patas tem uma aranha?",
                Explicacao: "As aranhas possuem oito patas.",
                respostas: ["Oito", "Duas", "Quatro", "Seis"]
            },
            {
                pergunta: "3. Qual é a cor de uma banana madura?",
                Explicacao: "Uma banana madura geralmente apresenta casca amarela.",
                respostas: ["Amarela", "Azul", "Roxa", "Verde"]
            },
            {
                pergunta: "4. Quanto é 2 + 2?",
                Explicacao: "Somando dois mais dois, temos quatro.",
                respostas: ["4", "3", "5", "22"]
            },
            {
                pergunta: "5. Onde os peixes vivem?",
                Explicacao: "Os peixes vivem na água, como rios, lagos e oceanos.",
                respostas: ["Na água", "Nas árvores", "No deserto", "Nas nuvens"]
            }
        ]
    };

    var arquivo = file_text_open_write(pasta + ".EXEMPLO.json");

    file_text_write_string(arquivo, json_stringify(exemplo));
    file_text_close(arquivo);
}


// --------------------------------------------------
// PROCURANDO JSONs NA PASTA
// --------------------------------------------------

json_index = 0;
json_list = [];

var arquivo = file_find_first(pasta + "*.json", fa_none);

while (arquivo != "") {

    arquivo = string_delete(arquivo, string_length(arquivo) - 4, 5);

    array_push(json_list, arquivo);

    arquivo = file_find_next();
}

file_find_close();

// --------------------------------------------------
// CARREGANDO A PRÓXIMA PERGUNTA
// --------------------------------------------------

proxima_pergunta = function(){
	questao = lista_questao[global.lista]
	correct = perguntas_ia[questao].respostas[0]
	array_shuffle_ext(perguntas_ia[questao].respostas)
}

// --------------------------------------------------
// CARREGANDO QUESTIONÁRIO
// --------------------------------------------------

carregar_questionario = function(file_name) {

    crFile = file_name;

    var caminho = pasta + crFile + ".json";

    if (!file_exists(caminho)) {
        show_message("Arquivo não encontrado:\n" + caminho);
        return;
    }

    var _buffer = buffer_load(caminho);

    if (_buffer < 0) {
        show_message("Não foi possível carregar o arquivo.");
        return;
    }

    var _json = buffer_read(_buffer, buffer_string);

    buffer_delete(_buffer);
	
	var _dados;
	
    try {
	    _dados = json_parse(_json);
	}
	catch(_e) {
	    show_message("Erro de escrita no JSON:\n" + _e.message);
	    return;
	}

    // Validando estrutura principal
    if (!is_struct(_dados)
    || !variable_struct_exists(_dados, "questoes")
    || !is_array(_dados.questoes)) {

        show_message("Formato de JSON inválido.");
        return;
    }

    perguntas_ia = _dados.questoes;

    qnt_questoes = array_length(perguntas_ia);

    if (qnt_questoes <= 0) {
        perguntas_ia = noone;
        show_message("Este questionário não possui questões.");
        return;
    }

    // Validando questões individuais
    for (var i = 0; i < qnt_questoes; i++) {

        var _p = perguntas_ia[i];

        if (!is_struct(_p)
        || !variable_struct_exists(_p, "pergunta")
		|| !variable_struct_exists(_p, "Explicacao")
        || !variable_struct_exists(_p, "respostas")
        || !is_array(_p.respostas)
        || array_length(_p.respostas) != 4) {

            perguntas_ia = noone;
            show_message("Questão inválida no JSON: " + string(i + 1));
            return;
        }
    }

    // Organizando questões
    lista_questao = array_create_ext(qnt_questoes, function(_index) {
        return _index;
    });

    array_shuffle_ext(lista_questao);

    proxima_pergunta();
};

// --------------------------------------------------
// MÉTODO FINALIZADOR DO QUESTIONÁRIO
// --------------------------------------------------
finalizar = function(){
	if (erroQt > 0) {
        erroList += $"\n Quantidade de erros: {erroQt}";
		
		// Script que salva a correção
        correcaoFile(crFile);
        show_message(erroList);
    }
    else show_message("Parabéns, você acertou tudo!!!\n reiniciando lista de exercicios.");

    game_restart();
}

// --------------------------------------------------
// CONFIGURAÇÕES DOS BOTÕES
// --------------------------------------------------

var pc = 0.8;
var display_w = display_get_width() * pc / 2;
var display_h = display_get_height() * pc / 2;

setas = new Botao(spr_setas, display_w - 158, display_h + 256, 1, 3, 30);