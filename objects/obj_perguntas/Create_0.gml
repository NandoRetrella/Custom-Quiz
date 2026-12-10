/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

cor = c_black
questao = 0

erroQt = 0
erroList = $"Caminho para o arquivo das correções: C:\Users\(Seu usuario)\AppData\Local\QUIZ_DE_ESTUDOS \n Questões que foram erradas: \n"

perguntas_ia = noone;

// Criando arquivo de exemplo.
if(!file_exists("JSONs/EXEMPLO.json")){
	
	var exemplo = {
	    nome: "JSON de exemplo.",

	    questoes: [
	        {
	            pergunta: "1. Qual animal faz 'miau'?",
	            Explicacao: "O gato é conhecido por fazer 'miau'.",
	            respostas: [
	                "Gato",
	                "Cachorro",
	                "Vaca",
	                "Galinha"
	            ]
	        },
	        {
	            pergunta: "2. Quantas patas tem uma aranha?",
	            Explicacao: "As aranhas possuem oito patas.",
	            respostas: [
	                "Oito",
	                "Duas",
	                "Quatro",
	                "Seis"
	            ]
	        },
	        {
	            pergunta: "3. Qual é a cor de uma banana madura?",
	            Explicacao: "Uma banana madura geralmente apresenta casca amarela.",
	            respostas: [
	                "Amarela",
	                "Azul",
	                "Roxa",
	                "Verde"
	            ]
	        },
	        {
	            pergunta: "4. Quanto é 2 + 2?",
	            Explicacao: "Somando dois mais dois, temos quatro.",
	            respostas: [
	                "4",
	                "3",
	                "5",
	                "22"
	            ]
	        },
	        {
	            pergunta: "5. Onde os peixes vivem?",
	            Explicacao: "Os peixes vivem na água, como rios, lagos e oceanos.",
	            respostas: [
	                "Na água",
	                "Nas árvores",
	                "No deserto",
	                "Nas nuvens"
	            ]
	        }
	    ]
	};
	
	var arquivo = file_text_open_write("JSONs/EXEMPLO.json");
	
	file_text_write_string(arquivo, json_stringify(exemplo));

	file_text_close(arquivo);
}

//------ Procurando JSONs na pasta de salvamento
var pasta = game_save_id + "JSONs/";

json_index = 0;
json_list = [];

// Garante que a pasta existe antes de procurar
if (!directory_exists(pasta)) {
    directory_create(pasta);
}

var arquivo = file_find_first(pasta + "*.json", fa_none);

while (arquivo != "") {
	
	arquivo = string_delete(arquivo, string_length(arquivo) - 4, 5);
	
    array_push(json_list, arquivo);
    arquivo = file_find_next();
}

file_find_close();

//Função referente as perguntas deve ser colocada aqui
QuestLoad = function(file_name)
{
	crFile = file_name + ".json";
	
	var json = $"JSONs/{crFile}"
	
	if(file_exists(json))
	{
		// 1. Carrega o arquivo JSON da pasta do jogo
		var _buffer = buffer_load(json);
		var _json_string = buffer_read(_buffer, buffer_string);
		buffer_delete(_buffer);

		// 2. Transforma o texto JSON em Structs/Arrays nativos do GML
		var _dados_brutos = json_parse(_json_string);
		
		// Verificando o nome do questionário e o array de questões
		var ver_nome = variable_struct_exists(_dados_brutos, "nome");
		var ver_questoes = variable_struct_exists(_dados_brutos, "questoes");

		// Dados de cada uma das questões
		var array_questoes = _dados_brutos[$ "questoes"];
		
		// Quantidade de questões no array
		var qt_questoes = array_length(array_questoes);
		
		// Verificando os dados de cada uma das questões
		
		var ver_array = true;
		
		for(var i = 0; i < qt_questoes; i++){
			var ver_pergunta = variable_struct_exists(array_questoes[i], "pergunta");
			var ver_explicacao = variable_struct_exists(array_questoes[i], "Explicacao");
			var ver_respostas = variable_struct_exists(array_questoes[i], "respostas");
			
			if(!ver_pergunta || !ver_explicacao || !ver_respostas){
				ver_array = false;
				break;
			}
		}
		
		if(!ver_nome || !ver_questoes || !ver_array){
			
			show_message("Seu arquivo .JSON está fora do padrão estabelecido para ser utilizado nesse programa.\nPor favor, corrija o arquivo seguindo o padrão do EXEMPLO.json.\n");
			exit;
		}
		
		// 3. Nome do questionário
		nome_questionario = _dados_brutos[$ "nome"];
		
		// 4. Salva a lista de perguntas na sua variável
		perguntas_ia = _dados_brutos[$ "questoes"];
	}
	else{
		show_message("O arquivo não existe.")
		exit;
	}
	
	qnt_questoes = array_length(perguntas_ia)

	questao = irandom_range(0, 24)

	lista_questao = array_create_ext(qnt_questoes, function(_index){return _index;});
	array_shuffle_ext(lista_questao)
	questao = lista_questao[global.lista]

	correct = perguntas_ia[questao].respostas[0]
	array_shuffle_ext(perguntas_ia[questao].respostas)
}

var pc = .8
var display_w = display_get_width() * pc / 2;
var display_h = display_get_height() * pc / 2;

setas = new Botao(spr_setas, display_w-158, display_h+256, 1, 3, 30);




