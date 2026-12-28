# 🎯 Custom Quiz

**Um jogo de perguntas e respostas personalizável por arquivos JSON.**

O **Custom Quiz** foi criado para transformar questionários em partidas de perguntas e respostas. Em vez de deixar as questões fixas no código, o conteúdo do questionário é organizado em um arquivo JSON: você define o nome do quiz, escreve as perguntas, cadastra as alternativas e adiciona uma explicação para cada questão.

A ideia é simples: **mude o conteúdo do JSON e crie questionários sobre os assuntos que quiser.**

<img width="1554" height="907" alt="image" src="https://github.com/user-attachments/assets/0650d5b7-35fa-4d35-a77f-ae5e76c1bb37" />

---

## ✨ O que você pode personalizar?

- **Nome do questionário:** identifique cada conjunto de perguntas.
- **Perguntas:** escreva questões sobre qualquer tema.
- **Alternativas:** adicione as opções de resposta de cada pergunta.
- **Explicações:** inclua um texto complementar para explicar o conteúdo da questão.

<img width="1552" height="904" alt="image" src="https://github.com/user-attachments/assets/2c3b1b4d-4727-4157-b754-c7ed7377857e" />
<img width="1551" height="903" alt="image" src="https://github.com/user-attachments/assets/83a48f98-7920-408e-9365-04ce92e23aa5" />

## 🧩 Como funciona o arquivo JSON

Cada questionário segue uma estrutura com duas propriedades principais:

| Propriedade | Descrição |
| --- | --- |
| `nome` | Nome ou título do questionário. |
| `questoes` | Lista de perguntas que fazem parte do questionário. |

Cada item de `questoes` possui:

| Propriedade | Descrição |
| --- | --- |
| `pergunta` | Enunciado da questão. |
| `respostas` | Lista de alternativas disponíveis. |
| `Explicacao` | Texto que explica ou complementa a questão. |

### Exemplo de questionário

```json
{
  "nome": "Conhecimentos Gerais",
  "questoes": [
    {
      "pergunta": "1. Qual é o maior planeta do Sistema Solar?",
      "respostas": [
        "Júpiter",
        "Marte",
        "Terra",
        "Vênus"
      ],
      "Explicacao": "Júpiter é o maior planeta do Sistema Solar, tanto em diâmetro quanto em massa."
    },
    {
      "pergunta": "2. Qual linguagem é utilizada no GameMaker?",
      "respostas": [
        "GML",
        "Python",
        "Java",
        "C++"
      ],
      "Explicacao": "GML (GameMaker Language) é a linguagem de programação do GameMaker."
    }
  ]
}
```

> **Importante:** a primeira alternativa do array `respostas` deve ser sempre a resposta correta. As alternativas seguintes são as opções incorretas.

## 🛠️ Tecnologias

- **GameMaker** — ambiente de desenvolvimento do jogo.
- **JSON** — formato utilizado para estruturar os questionários.
- **GML (GameMaker Language)** — linguagem de programação própria do GameMaker, com sintaxe inspirada em linguagens da família C e diversas semelhanças com JavaScript.

## 🚀 Como obter o projeto

Clone este repositório:

```bash
git clone https://github.com/NandoRetrella/Custom-Quiz.git
```

Depois, abra o arquivo do projeto (`.yyp`) no GameMaker e execute-o pelo ambiente de desenvolvimento.

## 📝 Criando seu próprio quiz

1. Crie ou abra um arquivo JSON seguindo a estrutura apresentada acima. Se preferir, você pode utilizar o arquivo de exemplo criado ao iniciar o jogo, que fica na mesma pasta onde ficam todos os seus outros questionários.
3. Defina o título em `nome`.
4. Adicione suas questões dentro do array `questoes`.
5. Para cada questão, preencha `pergunta`, `respostas` e `Explicacao`.
6. Confira se o JSON está válido e se a resposta correta está sempre na primeira posição de `respostas`.

Você pode adicionar quantas questões forem necessárias, mantendo o mesmo formato para cada item.

## 💡 Exemplos de uso

O formato permite montar questionários para diferentes finalidades, como:

- Revisão de conteúdos escolares ou universitários;
- Estudos de programação e tecnologia;
- Perguntas de conhecimentos gerais;
- Questionários personalizados para aprender e revisar qualquer assunto.

---
