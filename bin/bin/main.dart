import 'dart:io';

void main() {
  print('====================================');
  print('       QUIZ DE CONHECIMENTOS GERAIS');
  print('====================================');
  print('Bem-vindo ao nosso quiz!');
  print('Teste seus conhecimentos!');
  print('');

  stdout.write('Digite seu nome: ');
  String nome = stdin.readLineSync() ?? 'Jogador';

  int acertos = 0;

  List<Map<String, dynamic>> perguntas = [
    {
      'pergunta': 'Qual é o maior planeta do Sistema Solar?',
      'alternativas': ['A) Terra', 'B) Marte', 'C) Jupiter', 'D) Venus'],
      'resposta': 'C'
    },
    {
      'pergunta': 'Quantos lados tem um hexagono?',
      'alternativas': ['A) 5', 'B) 6', 'C) 7', 'D) 8'],
      'resposta': 'B'
    },
    {
      'pergunta': 'Qual é a capital do Brasil?',
      'alternativas': ['A) Sao Paulo', 'B) Rio de Janeiro', 'C) Salvador', 'D) Brasilia'],
      'resposta': 'D'
    },
    {
      'pergunta': 'Qual animal é conhecido como rei da selva?',
      'alternativas': ['A) Tigre', 'B) Elefante', 'C) Leao', 'D) Girafa'],
      'resposta': 'C'
    },
    {
      'pergunta': 'Qual planeta é conhecido como planeta vermelho?',
      'alternativas': ['A) Marte', 'B) Saturno', 'C) Mercurio', 'D) Netuno'],
      'resposta': 'A'
    }
  ];

  for (int i = 0; i < perguntas.length; i++) {
    print('');
    print('------------------------------------');
    print('Pergunta ${i + 1} de ${perguntas.length}');
    print(perguntas[i]['pergunta']);

    for (String alternativa in perguntas[i]['alternativas']) {
      print(alternativa);
    }

    String resposta;
    do {
      stdout.write('Resposta (A, B, C ou D): ');
      resposta = (stdin.readLineSync() ?? '').trim().toUpperCase();

      if (!['A', 'B', 'C', 'D'].contains(resposta)) {
        print('Resposta invalida! Digite A, B, C ou D.');
      }
    } while (!['A', 'B', 'C', 'D'].contains(resposta));

    if (resposta == perguntas[i]['resposta']) {
      print('Parabens! Voce acertou!');
      acertos++;
    } else {
      print('Resposta incorreta!');
      print('A resposta correta era ${perguntas[i]['resposta']}.');
    }
  }

  print('');
  print('====================================');
  print('           RESULTADO FINAL');
  print('====================================');
  print('$nome, voce acertou $acertos de 5 perguntas!');

  if (acertos == 5) {
    print('Excelente! Voce acertou todas!');
  } else if (acertos >= 3) {
    print('Muito bem! Voce foi muito bem no quiz!');
  } else if (acertos >= 1) {
    print('Bom trabalho! Continue estudando!');
  } else {
    print('Nao desista! Tente novamente!');
  }

  print('====================================');
  print('Obrigado por jogar!');
}
